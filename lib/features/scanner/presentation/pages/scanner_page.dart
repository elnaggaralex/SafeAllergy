import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:safe_allergy/services/allergy_service.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:safe_allergy/widgets/allergy_item_chip.dart';
import 'package:safe_allergy/features/product/presentation/pages/product_details_page.dart';
import 'package:safe_allergy/features/product/data/models/product_model.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import '../blocs/scanner_bloc.dart';
import '../blocs/scanner_state.dart';

class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ScannerBloc>(),
      child: const ScannerView(),
    );
  }
}

class ScannerView extends StatefulWidget {
  const ScannerView({super.key});

  @override
  State<ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<ScannerView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  final MobileScannerController _scannerController = MobileScannerController();
  bool _isPermissionGranted = false;
  bool _isSaved = false;
  String? _lastScannedBarcode;
  DateTime? _lastScanTime;

  final Color _primaryColor = const Color(0xFF13EC5B);

  @override
  void initState() {
    super.initState();
    _checkCameraPermission();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scannerController.dispose();
    super.dispose();
  }

  Future<void> _checkCameraPermission() async {
    final status = await Permission.camera.request();
    if (!mounted) return;

    if (status.isDenied || status.isPermanentlyDenied) {
      _showPermissionDeniedAlert();
    } else {
      setState(() {
        _isPermissionGranted = true;
      });
    }
  }

  void _showPermissionDeniedAlert() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(l10n.cameraPermission),
        content: Text(l10n.cameraPermissionRequired),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text(l10n.settings),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocConsumer<ScannerBloc, ScannerState>(
        listener: (context, state) async {
          if (state is ScannerLoaded) {
            final alreadySaved = await SavedService.isProductSaved(state.product.barcode ?? '');
            if (mounted) {
              setState(() {
                _isSaved = alreadySaved;
              });
            }
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              // Background VIEW - Live Camera or Mock
              Positioned.fill(
                child: _isPermissionGranted
                    ? MobileScanner(
                        controller: _scannerController,
                        onDetect: (capture) {
                          final List<Barcode> barcodes = capture.barcodes;
                          for (final barcode in barcodes) {
                            final rawValue = barcode.rawValue;
                            if (rawValue != null && rawValue.isNotEmpty) {
                              _onBarcodeDetected(context, rawValue);
                            }
                          }
                        },
                      )
                    : _buildMockCamera(),
              ),

              SafeArea(
                child: Column(
                  children: [
                    _buildTopBar(context, l10n),
                    _buildScannerOverlay(l10n),
                    if (state is! ScannerInitial)
                      _buildDetectionPanel(context, state, l10n),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _onBarcodeDetected(BuildContext context, String barcode) {
    final now = DateTime.now();
    if (_lastScannedBarcode == barcode &&
        _lastScanTime != null &&
        now.difference(_lastScanTime!).inMilliseconds < 2000) {
      return;
    }

    _lastScannedBarcode = barcode;
    _lastScanTime = now;
    context.read<ScannerBloc>().add(ScanBarcodeEvent(barcode));
  }

  Widget _buildMockCamera() {
    return Stack(
      children: [
        Positioned.fill(
          child: CachedNetworkImage(
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDYn92LPdgWMwq3WPE6QJBhllHjipBdDffLiCWEbYT6-i-F2y0sHoBlxNx1UNsQKVAJ7TS9J-fhLNI3fKoMCW__zQ-NjODE9YpmTiR30q66lLTrDJAbQEHbw_pXStGeAVmky6J23KXGRxdVCXT78jfPalI1vW8zXCNpl6cCxJrjlexPP7PtjEkyjX6gQSlE2z6E_CGu7AA73yaQgv4l4E4WU8UYK5Vf-2h4ASEXoHCR0-rRgbuao2Fu1vdZiS_Sx1aptmCLuo2wX_o',
            fit: BoxFit.cover,
            color: Colors.black.withValues(alpha: 0.5),
            colorBlendMode: BlendMode.darken,
            placeholder: (context, url) => Container(
              color: Colors.black,
              child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            errorWidget: (context, url, error) => Container(color: Colors.black),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => Navigator.of(context).pop(),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white),
            ),
          ),
          Text(
            l10n.scanProduct,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          InkWell(
            onTap: () => _scannerController.toggleTorch(),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.flashlight_on, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerOverlay(AppLocalizations l10n) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                l10n.positionBarcode,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 288,
              height: 192,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                        width: 2,
                      ),
                    ),
                  ),
                  _buildScannerCorner(Alignment.topLeft),
                  _buildScannerCorner(Alignment.topRight),
                  _buildScannerCorner(Alignment.bottomLeft),
                  _buildScannerCorner(Alignment.bottomRight),
                  AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Positioned(
                        top: (_animation.value * 192) - 1,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                _primaryColor,
                                Colors.transparent,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _primaryColor,
                                blurRadius: 15,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Row(
              children: [
                Expanded(child: _buildQuickTip(Icons.light_mode, l10n.goodLighting)),
                const SizedBox(width: 12),
                Expanded(child: _buildQuickTip(Icons.center_focus_strong, l10n.stayCentered)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScannerCorner(Alignment alignment) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          border: Border(
            top: (alignment == Alignment.topLeft || alignment == Alignment.topRight)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
            bottom: (alignment == Alignment.bottomLeft || alignment == Alignment.bottomRight)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
            left: (alignment == Alignment.topLeft || alignment == Alignment.bottomLeft)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
            right: (alignment == Alignment.topRight || alignment == Alignment.bottomRight)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
          ),
          borderRadius: BorderRadius.only(
            topLeft: alignment == Alignment.topLeft ? const Radius.circular(8) : Radius.zero,
            topRight: alignment == Alignment.topRight ? const Radius.circular(8) : Radius.zero,
            bottomLeft: alignment == Alignment.bottomLeft ? const Radius.circular(8) : Radius.zero,
            bottomRight: alignment == Alignment.bottomRight ? const Radius.circular(8) : Radius.zero,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickTip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: _primaryColor, size: 20),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetectionPanel(BuildContext context, ScannerState state, AppLocalizations l10n) {
    var isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! > 500) {
          context.read<ScannerBloc>().add(ResetScannerEvent());
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF102216) : const Color(0xFFF6F8F6),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              offset: const Offset(0, -8),
              blurRadius: 30,
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => context.read<ScannerBloc>().add(ResetScannerEvent()),
                      ),
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[700] : const Color(0xFFDBE6DF),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: _buildPanelContent(context, state, l10n, isDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelContent(BuildContext context, ScannerState state, AppLocalizations l10n, bool isDark) {
    if (state is ScannerLoading) {
      return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
    } else if (state is ScannerError) {
      final displayMessage = state.message == 'OPEN_FOOD_FACTS_DOWNTIME'
          ? l10n.openFoodFactsDowntime
          : state.message;
      return SizedBox(
        height: 120,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              displayMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      );
    } else if (state is ScannerLoaded) {
      final product = state.product;
      final isSafe = AllergyService.isProductSafe(product);
      return Column(
        children: [
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailsPage(
                  product: ProductModel.fromOpenFoodFacts(product),
                ),
              ),
            ),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSafe ? _primaryColor.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSafe ? _primaryColor.withValues(alpha: 0.2) : Colors.red.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isSafe ? _primaryColor : Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                    child: product.imageFrontUrl != null && product.imageFrontUrl!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: CachedNetworkImage(
                              imageUrl: product.imageFrontUrl!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: Colors.grey.shade100,
                                child: const Center(
                                  child: SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(strokeWidth: 1.5),
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => Icon(
                                isSafe ? Icons.check_circle : Icons.warning_rounded,
                                size: 32,
                                color: Colors.black,
                              ),
                            ),
                          )
                        : Icon(isSafe ? Icons.check_circle : Icons.warning_rounded, size: 32, color: Colors.black),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isSafe ? l10n.safeForYou : l10n.notSafeForYou,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSafe ? (isDark ? _primaryColor : Colors.green[800]) : Colors.red[700],
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.productName ?? 'Unknown Product',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          product.brands ?? 'Unknown Brand',
                          style: TextStyle(fontSize: 14, color: isDark ? Colors.grey[400] : Colors.grey[500]),
                        ),
                        if (AllergyService.getProductAllergens(product).isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: AllergyService.getProductAllergens(product).map((allergy) {
                              final isUserAllergy = PreferencesService.selectedAllergies.contains(allergy);
                              return AllergyItemChip(allergyName: allergy, isWarning: isUserAllergy);
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildNutritionGrid(product, l10n, isDark),
          const SizedBox(height: 16),
          _buildSaveButton(context, product),
          const SizedBox(height: 16),
          _buildViewDetailsButton(context, product, l10n),
          const SizedBox(height: 24),
        ],
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildNutritionGrid(Product product, AppLocalizations l10n, bool isDark) {
    return Row(
      children: [
        Expanded(child: _buildNutritionBox(l10n.calories, '${product.nutriments?.getValue(Nutrient.energyKCal, PerSize.oneHundredGrams)?.toInt() ?? 'N/A'} ${l10n.kcal}', isDark)),
        const SizedBox(width: 12),
        Expanded(child: _buildNutritionBox(l10n.sugar, '${product.nutriments?.getValue(Nutrient.sugars, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 'N/A'}${l10n.grams}', isDark)),
        const SizedBox(width: 12),
        Expanded(child: _buildNutritionBox(l10n.fats, '${product.nutriments?.getValue(Nutrient.fat, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 'N/A'}${l10n.grams}', isDark)),
      ],
    );
  }

  Widget _buildNutritionBox(String label, String value, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context, Product product) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: () async {
          final sp = SavedProduct(
            name: product.productName ?? 'Unknown Product',
            brand: product.brands ?? 'Unknown Brand',
            imageUrl: product.imageFrontUrl,
            barcode: product.barcode ?? '',
            tags: [],
          );
          final messenger = ScaffoldMessenger.of(context);
          await SavedService.toggleProduct(sp);
          final saved = await SavedService.isProductSaved(product.barcode ?? '');
          if (!mounted) return;
          setState(() => _isSaved = saved);
          messenger.showSnackBar(SnackBar(
            content: Text(saved ? 'تم الحفظ في المحفوظات' : 'تم الإزالة من المحفوظات'),
            duration: const Duration(seconds: 2),
          ));
        },
        icon: Icon(_isSaved ? Icons.favorite : Icons.favorite_border, color: _primaryColor),
        label: Text(_isSaved ? 'محفوظ' : 'احفظ المنتج', style: TextStyle(color: _primaryColor)),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: _primaryColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildViewDetailsButton(BuildContext context, Product product, AppLocalizations l10n) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsPage(product: ProductModel.fromOpenFoodFacts(product)),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(l10n.viewFullIngredientList, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
