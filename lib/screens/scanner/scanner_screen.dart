import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:safe_allergy/services/food_service.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:safe_allergy/services/allergy_service.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/widgets/allergy_item_chip.dart';
import 'package:safe_allergy/features/home/data/models/product_model.dart';
import 'package:safe_allergy/screens/product_details/product_details_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  final MobileScannerController _scannerController = MobileScannerController();
  bool _isPermissionGranted = false;
  Product? _detectedProduct;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isPanelVisible = false;
  bool _isSaved = false;
  String? _lastScannedBarcode;
  DateTime? _lastScanTime;

  final Color _primaryColor = const Color(0xFF13EC5B);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkCameraPermission();
    });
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
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back from Scanner Screen
            },
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back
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
      extendBody: true,
      bottomNavigationBar: _buildBottomCameraControls(),
      body: Stack(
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
                          debugPrint('Barcode found! $rawValue');
                          _fetchProductData(rawValue);
                        }
                      }
                    },
                  )
                : Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuDYn92LPdgWMwq3WPE6QJBhllHjipBdDffLiCWEbYT6-i-F2y0sHoBlxNx1UNsQKVAJ7TS9J-fhLNI3fKoMCW__zQ-NjODE9YpmTiR30q66lLTrDJAbQEHbw_pXStGeAVmky6J23KXGRxdVCXT78jfPalI1vW8zXCNpl6cCxJrjlexPP7PtjEkyjX6gQSlE2z6E_CGu7AA73yaQgv4l4E4WU8UYK5Vf-2h4ASEXoHCR0-rRgbuao2Fu1vdZiS_Sx1aptmCLuo2wX_o',
                          fit: BoxFit.cover,
                          color: Colors.black.withValues(alpha: 0.5),
                          colorBlendMode: BlendMode.darken,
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
                  ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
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
                          child: const Icon(
                            Icons.flashlight_on,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Center Scanning UI
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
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

                        // Scanner Frame
                        SizedBox(
                          width: 288,
                          height: 192,
                          child: Stack(
                            children: [
                              // Border box with low opacity
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.3),
                                    width: 2,
                                  ),
                                ),
                              ),
                              // Corners
                              _buildScannerCorner(Alignment.topLeft),
                              _buildScannerCorner(Alignment.topRight),
                              _buildScannerCorner(Alignment.bottomLeft),
                              _buildScannerCorner(Alignment.bottomRight),
                              // Animated Scan Line
                              AnimatedBuilder(
                                animation: _animation,
                                builder: (context, child) {
                                  return Positioned(
                                    top:
                                        (_animation.value * 192) -
                                        1, // Moving line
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

                        // Quick Tips
                        Row(
                          children: [
                            Expanded(
                              child: _buildQuickTip(
                                Icons.light_mode,
                                l10n.goodLighting,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildQuickTip(
                                Icons.center_focus_strong,
                                l10n.stayCentered,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Detection Slide-up Panel
                if (_isPanelVisible || _isLoading || _errorMessage != null)
                  _buildDetectionPanel(context),
              ],
            ),
          ),
        ],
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
            top:
                (alignment == Alignment.topLeft ||
                    alignment == Alignment.topRight)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
            bottom:
                (alignment == Alignment.bottomLeft ||
                    alignment == Alignment.bottomRight)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
            left:
                (alignment == Alignment.topLeft ||
                    alignment == Alignment.bottomLeft)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
            right:
                (alignment == Alignment.topRight ||
                    alignment == Alignment.bottomRight)
                ? BorderSide(color: _primaryColor, width: 4)
                : BorderSide.none,
          ),
          borderRadius: BorderRadius.only(
            topLeft: alignment == Alignment.topLeft
                ? const Radius.circular(8)
                : Radius.zero,
            topRight: alignment == Alignment.topRight
                ? const Radius.circular(8)
                : Radius.zero,
            bottomLeft: alignment == Alignment.bottomLeft
                ? const Radius.circular(8)
                : Radius.zero,
            bottomRight: alignment == Alignment.bottomRight
                ? const Radius.circular(8)
                : Radius.zero,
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

  Future<void> _fetchProductData(String barcode) async {
    final now = DateTime.now();
    
    // Check if we scanned this exact barcode recently (within 2 seconds)
    if (_lastScannedBarcode == barcode && 
        _lastScanTime != null && 
        now.difference(_lastScanTime!).inMilliseconds < 2000) {
      return;
    }

    if (_isLoading) return;
    if (_isPanelVisible && _detectedProduct?.barcode == barcode) return;

    _lastScannedBarcode = barcode;
    _lastScanTime = now;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _detectedProduct = null;
      _isPanelVisible = true;
      _isSaved = false;
    });

    try {
      debugPrint('Initiating fetch for barcode: $barcode');
      final product = await FoodService.getProduct(barcode);
      if (!mounted) return;

      final l10n = AppLocalizations.of(context)!;
      if (product != null) {
        final alreadySaved = await SavedService.isProductSaved(barcode);
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _detectedProduct = product;
          _isSaved = alreadySaved;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = l10n.productNotFound;
        });
      }
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _isLoading = false;
        _errorMessage = l10n.errorFetchingProduct;
      });
    }
  }

  Widget _buildDetectionPanel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    var isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! > 500) {
          // Swiped down
          setState(() {
            _isPanelVisible = false;
            _errorMessage = null;
          });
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
            // Handle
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
                        onPressed: () {
                          setState(() {
                            _isPanelVisible = false;
                            _errorMessage = null;
                          });
                        },
                      ),
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.grey[700]
                          : const Color(0xFFDBE6DF),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 8.0,
              ),
              child: Column(
                children: [
                  if (_isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (_errorMessage != null)
                    Center(
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    )
                  else if (_detectedProduct != null)
                    // Detection Result
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailsScreen(
                              product: ProductModel.fromOpenFoodFacts(_detectedProduct!),
                            ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AllergyService.isProductSafe(_detectedProduct!)
                              ? _primaryColor.withValues(alpha: 0.1)
                              : Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AllergyService.isProductSafe(_detectedProduct!)
                                ? _primaryColor.withValues(alpha: 0.2)
                                : Colors.red.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: AllergyService.isProductSafe(_detectedProduct!)
                                    ? _primaryColor
                                    : Colors.redAccent,
                                shape: BoxShape.circle,
                              ),
                              child: _detectedProduct?.imageFrontUrl != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(28),
                                      child: Image.network(
                                        _detectedProduct!.imageFrontUrl!,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Icon(
                                      AllergyService.isProductSafe(_detectedProduct!)
                                          ? Icons.check_circle
                                          : Icons.warning_rounded,
                                      size: 32,
                                      color: Colors.black,
                                    ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        AllergyService.isProductSafe(_detectedProduct!)
                                            ? l10n.safeForYou
                                            : l10n.notSafeForYou,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: AllergyService.isProductSafe(_detectedProduct!)
                                              ? (isDark ? _primaryColor : Colors.green[800])
                                              : Colors.red[700],
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _detectedProduct?.productName ??
                                        'Unknown Product',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _detectedProduct?.brands ?? 'Unknown Brand',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isDark
                                          ? Colors.grey[400]
                                          : Colors.grey[500],
                                    ),
                                  ),
                                  if (AllergyService.getProductAllergens(_detectedProduct!).isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      alignment: WrapAlignment.start,
                                      children: AllergyService.getProductAllergens(_detectedProduct!)
                                          .map((allergy) {
                                        final isUserAllergy = PreferencesService.selectedAllergies.contains(allergy);
                                        return AllergyItemChip(
                                          allergyName: allergy,
                                          isWarning: isUserAllergy,
                                        );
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

                  if (_detectedProduct != null) ...[
                    // Nutrition Grid
                    Row(
                      children: [
                        Expanded(
                          child: _buildNutritionBox(
                            l10n.calories,
                            '${_detectedProduct?.nutriments?.getValue(Nutrient.energyKCal, PerSize.oneHundredGrams)?.toInt() ?? 'N/A'} kcal',
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildNutritionBox(
                            l10n.sugar,
                            '${_detectedProduct?.nutriments?.getValue(Nutrient.sugars, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 'N/A'}g',
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildNutritionBox(
                            l10n.fats,
                            '${_detectedProduct?.nutriments?.getValue(Nutrient.fat, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 'N/A'}g',
                            isDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Save button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: _detectedProduct == null
                            ? null
                            : () async {
                                final barcode =
                                    _detectedProduct!.barcode ?? '';
                                final sp = SavedProduct(
                                  name: _detectedProduct!.productName ??
                                      'Unknown Product',
                                  brand: _detectedProduct!.brands ??
                                      'Unknown Brand',
                                  imageUrl:
                                      _detectedProduct!.imageFrontUrl,
                                  barcode: barcode,
                                  tags: [],
                                );
                                final messenger = ScaffoldMessenger.of(context);
                                await SavedService.toggleProduct(sp);
                                final saved =
                                    await SavedService.isProductSaved(
                                        barcode);
                                if (!mounted) return;
                                setState(() => _isSaved = saved);
                                messenger.showSnackBar(SnackBar(
                                  content: Text(saved
                                      ? 'تم الحفظ في المحفوظات'
                                      : 'تم الإزالة من المحفوظات'),
                                  duration:
                                      const Duration(seconds: 2),
                                ));
                              },
                        icon: Icon(
                          _isSaved
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: _primaryColor,
                        ),
                        label: Text(
                          _isSaved ? 'محفوظ' : 'احفظ المنتج',
                          style: TextStyle(color: _primaryColor),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: _primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],

                  // View Full list Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _detectedProduct == null
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailsScreen(
                                    product: ProductModel.fromOpenFoodFacts(_detectedProduct!),
                                  ),
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        l10n.viewFullIngredientList,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomCameraControls() {
    final l10n = AppLocalizations.of(context)!;
    var isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withValues(alpha: 0.8)
            : Colors.white.withValues(alpha: 0.8),
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildBottomControl(
            Icon(Icons.history, color: Colors.grey[400]),
            l10n.history,
            isDark,
          ),
          Container(
            width: 64,
            height: 64,
            transform: Matrix4.translationValues(0, -24, 0),
            decoration: BoxDecoration(
              color: _primaryColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark ? Colors.black : Colors.white,
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: _primaryColor.withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.document_scanner,
              size: 32,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 48), // Spacer to keep scanner centered
        ],
      ),
    );
  }

  Widget _buildNutritionBox(String label, String value, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
        ),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControl(
    Widget iconWidget,
    String label,
    bool isDark, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          iconWidget,
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}
