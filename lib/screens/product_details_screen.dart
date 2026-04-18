import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/home/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/home/domain/entities/store_entity.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/services/firestore_service.dart';
import 'package:safe_allergy/screens/store_details_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductEntity product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  static const _primary = Color(0xFF13EC5B);
  StoreEntity? _linkedStore;
  bool _isLoadingStore = false;

  @override
  void initState() {
    super.initState();
    _checkIfSaved();
    _fetchStore();
  }

  Future<void> _checkIfSaved() async {
    await SavedService.isProductSaved(widget.product.barcode);
  }

  Future<void> _fetchStore() async {
    if (widget.product.storeId == null) return;

    setState(() => _isLoadingStore = true);
    final store = await FirestoreService().getStoreById(widget.product.storeId!);
    if (mounted) {
      setState(() {
        _linkedStore = store;
        _isLoadingStore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final product = widget.product;

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          l10n.productDetails,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            isAr ? Icons.arrow_forward : Icons.arrow_back,
            color: _primary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: _primary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image Area
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 320,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      image: product.imageUrl != null
                          ? DecorationImage(
                              image: NetworkImage(product.imageUrl!),
                              fit: BoxFit.cover,
                            )
                          : null,
                      color: Colors.grey[200],
                    ),
                    child: product.imageUrl == null
                        ? const Center(
                            child: Icon(Icons.inventory,
                                size: 80, color: Colors.grey))
                        : null,
                  ),
                  if (product.isSafe)
                    Positioned(
                      top: 16,
                      right: isAr ? 16 : null,
                      left: isAr ? null : 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.check_circle,
                                color: Colors.white, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              l10n.certifiedSafe,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Product Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.category ?? l10n.category,
                    style: const TextStyle(
                      color: _primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 26,
                    ),
                  ),
                  Text(
                    product.brand,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            if (_linkedStore != null || _isLoadingStore)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                child: GestureDetector(
                  onTap: _linkedStore != null
                      ? () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  StoreDetailsScreen(store: _linkedStore!),
                            ),
                          )
                      : null,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[100]!),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.storefront, color: _primary, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.availableAt,
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (_isLoadingStore)
                                Container(
                                  height: 16,
                                  width: 100,
                                  margin: const EdgeInsets.only(top: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[100],
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                )
                              else
                                Text(
                                  _linkedStore?.title ?? '',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Icon(
                          isAr ? Icons.chevron_left : Icons.chevron_right,
                          color: Colors.grey[400],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // Free From Section
            _buildSection(
              title: l10n.freeFromIngredients,
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: product.freeFrom.isNotEmpty
                    ? product.freeFrom.map((name) {
                        return _buildAllergyChip(
                          _getAllergyLabel(l10n, name),
                          PreferencesService.getIconForAllergy(name),
                        );
                      }).toList()
                    : [
                        _buildAllergyChip(
                            l10n.dairyFree, PreferencesService.getIconForAllergy('Dairy')),
                        _buildAllergyChip(
                            l10n.nutsFree, PreferencesService.getIconForAllergy('Tree Nuts')),
                        _buildAllergyChip(
                            l10n.glutenFree, PreferencesService.getIconForAllergy('Gluten')),
                        _buildAllergyChip(
                            l10n.soyFree, PreferencesService.getIconForAllergy('Soy')),
                      ],
              ),
            ),

            const SizedBox(height: 16),

            // About Product Section
            _buildSection(
              title: l10n.aboutProduct,
              child: Text(
                product.description ?? 'حليب شوفان كريمي عالي الجودة مصنوع من شوفان عضوي معتمد خالٍ من الجلوتين. مثالي للقهوة أو الحبوب أو الشرب مباشرة.',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Detail Cards Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildDetailCard(
                      label: l10n.calories,
                      value: '${product.calories ?? "120"} ${l10n.kcal}',
                      color: const Color(0xFFE8F9ED),
                      labelColor: Colors.green[800]!,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDetailCard(
                      label: l10n.certifiedOrganic,
                      value: '',
                      color: const Color(0xFFFFF1EB),
                      labelColor: const Color(0xFFC76239),
                      icon: Icons.eco,
                      isOrganic: true,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.shopping_cart_outlined),
                      label: Text(
                        l10n.addToShoppingList,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.qr_code_scanner),
                      label: Text(
                        l10n.scanAnotherProduct,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: BorderSide(color: Colors.grey[300]!),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  String _getAllergyLabel(AppLocalizations l10n, String name) {
    switch (name.toLowerCase()) {
      case 'dairy':
        return l10n.dairyFree;
      case 'peanuts':
        return l10n.peanutFree; // Wait, l10n has peanutFree
      case 'nuts':
      case 'tree nuts':
        return l10n.nutsFree;
      case 'gluten':
        return l10n.glutenFree;
      case 'soy':
        return l10n.soyFree;
      default:
        return name;
    }
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                    color: _primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildAllergyChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F8F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: _primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required String label,
    required String value,
    required Color color,
    required Color labelColor,
    IconData? icon,
    bool isOrganic = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: isOrganic ? CrossAxisAlignment.end : CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (icon != null) Icon(icon, color: labelColor, size: 24),
              const Spacer(),
              Text(
                label,
                style: TextStyle(
                  color: labelColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          if (value.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: labelColor,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
