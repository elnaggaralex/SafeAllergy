import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/product/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/store/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/store/domain/repositories/store_repository.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/features/store/presentation/pages/store_details_page.dart';
import 'widgets/product_section.dart';
import 'widgets/allergy_chip.dart';
import 'widgets/product_detail_card.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductEntity product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  static const _primary = Color(0xFF13EC5B);
  StoreEntity? _linkedStore;
  bool _isLoadingStore = false;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _checkIfSaved();
    _fetchStore();
  }

  Future<void> _checkIfSaved() async {
    final saved = await SavedService.isProductSaved(widget.product.barcode);
    if (mounted) {
      setState(() => _isSaved = saved);
    }
  }

  Future<void> _toggleSave() async {
    final p = SavedProduct(
      name: widget.product.name,
      brand: widget.product.brand,
      imageUrl: widget.product.imageUrl,
      barcode: widget.product.barcode,
      tags: widget.product.tags,
    );
    await SavedService.toggleProduct(p);
    _checkIfSaved();
  }

  Future<void> _fetchStore() async {
    if (widget.product.storeId == null) return;

    setState(() => _isLoadingStore = true);
    final store = await sl<StoreRepository>().getStoreById(widget.product.storeId!);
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
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isSaved ? Icons.favorite : Icons.favorite_border,
              color: _isSaved ? _primary : Colors.grey,
            ),
            onPressed: _toggleSave,
          ),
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

            const SizedBox(height: 16),

            // About Product Section
            ProductSection(
              title: l10n.aboutProduct,
              primaryColor: _primary,
              child: Text(
                product.description ?? l10n.noDescriptionAvailable,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 16),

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

            ProductSection(
              title: l10n.freeFromIngredients,
              primaryColor: _primary,
              child: product.freeFrom.isNotEmpty
                  ? Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.start,
                      children: product.freeFrom.map((name) {
                        return AllergyChip(
                          label: _getAllergyLabel(l10n, name),
                          icon: PreferencesService.getIconForAllergy(name),
                          primaryColor: _primary,
                        );
                      }).toList(),
                    )
                  : Text(
                      l10n.noAllergyInfo, // You might need to add this to l10n
                      style: TextStyle(color: Colors.grey[600]),
                    ),
            ),



            // Detail Cards Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: ProductDetailCard(
                      label: '',
                      value: '${product.calories ?? "--"} ${l10n.kcal}',
                      color: const Color(0xFFE8F9ED),
                      labelColor: Colors.green[800]!,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ProductDetailCard(
                      label: '',
                      value: product.isOrganic ? l10n.certifiedOrganic : l10n.notOrganic,
                      color: product.isOrganic ? const Color(0xFFFFF1EB) : Colors.grey[100]!,
                      labelColor: product.isOrganic ? const Color(0xFFC76239) : Colors.grey[600]!,
                      icon: product.isOrganic ? Icons.eco : Icons.info_outline,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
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
        return l10n.peanutFree;
      case 'nuts':
      case 'tree nuts':
        return l10n.nutsFree;
      case 'gluten':
        return l10n.glutenFree;
      case 'soy':
        return l10n.soyFree;
      case 'shellfish':
        return l10n.shellfishFree;
      case 'eggs':
        return l10n.eggsFree;
      default:
        return name;
    }
  }
}
