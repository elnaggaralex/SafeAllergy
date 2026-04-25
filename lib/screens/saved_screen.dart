import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:safe_allergy/services/firestore_service.dart';
import 'package:safe_allergy/features/home/domain/entities/product_entity.dart';
import 'package:safe_allergy/screens/store_details_screen.dart';
import 'package:safe_allergy/screens/product_details_screen.dart';

class SavedScreen extends StatefulWidget {
  final VoidCallback? onExplore;
  const SavedScreen({super.key, this.onExplore});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  List<SavedStore> _restaurants = [];
  List<SavedProduct> _products = [];
  bool _loading = true;
  final FirestoreService _firestoreService = FirestoreService();

  static const _primary = Color(0xFF13EC5B);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final stores = await SavedService.getStores();
    final products = await SavedService.getProducts();
    if (!mounted) return;
    setState(() {
      _restaurants = stores;
      _products = products;
      _loading = false;
    });
  }

  Future<void> _unsaveStore(String title) async {
    await SavedService.unsaveStore(title);
    setState(() => _restaurants.removeWhere((r) => r.title == title));
  }

  Future<void> _unsaveProduct(String barcode) async {
    await SavedService.unsaveProduct(barcode);
    setState(() => _products.removeWhere((p) => p.barcode == barcode));
  }

  Future<void> _openRestaurantDetails(SavedStore r) async {
    // Show loading indicator or handle it in details screen fetching
    // For now, let's fetch full store object
    final store = await _firestoreService.getStoreByTitle(r.title);
    if (store != null && mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => StoreDetailsScreen(store: store),
        ),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not find store details.')),
      );
    }
  }

  Future<void> _openProductDetails(SavedProduct p) async {
    // Map SavedProduct to ProductEntity
    final product = ProductEntity(
      id: p.barcode,
      name: p.name,
      brand: p.brand,
      barcode: p.barcode,
      imageUrl: p.imageUrl,
      tags: p.tags,
    );

    if (mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ProductDetailsScreen(product: product),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F8F6),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: Text(
            l10n.saved,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          bottom: TabBar(
            indicatorColor: _primary,
            labelColor: _primary,
            unselectedLabelColor: Colors.grey,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            tabs: [
              Tab(text: l10n.stores),
              Tab(text: l10n.products),
            ],
          ),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
                children: [
                  _buildRestaurantsTab(l10n),
                  _buildProductsTab(l10n),
                ],
              ),
      ),
    );
  }

  Widget _buildRestaurantsTab(AppLocalizations l10n) {
    if (_restaurants.isEmpty) {
      return _buildEmptyState(l10n);
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: _restaurants.length,
      itemBuilder: (context, index) {
        final r = _restaurants[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildRestaurantTile(r),
        );
      },
    );
  }

  Widget _buildProductsTab(AppLocalizations l10n) {
    if (_products.isEmpty) {
      return _buildEmptyState(l10n);
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final p = _products[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildProductTile(p),
        );
      },
    );
  }

  // ── Store tile ─────────────────────────────────────────────────────────

  Widget _buildRestaurantTile(SavedStore r) {
    return GestureDetector(
      onTap: () => _openRestaurantDetails(r),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            // Unsave heart
            GestureDetector(
              onTap: () => _unsaveStore(r.title),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.favorite, color: _primary, size: 26),
              ),
            ),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    r.description,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    children: [
                      Icon(Icons.verified, color: _primary, size: 13),
                      SizedBox(width: 4),
                      Text(
                        'معتمد آمن',
                        style: TextStyle(
                          color: _primary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Placeholder image
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child:
                  const Icon(Icons.store, size: 28, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // ── Product tile ────────────────────────────────────────────────────────────

  Widget _buildProductTile(SavedProduct p) {
    return GestureDetector(
      onTap: () => _openProductDetails(p),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            // Unsave heart
            GestureDetector(
              onTap: () => _unsaveProduct(p.barcode),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.favorite, color: _primary, size: 26),
              ),
            ),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    p.brand,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (p.tags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: p.tags
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: _primary.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                tag,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0DAB41),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
            // Product image or placeholder
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              clipBehavior: Clip.antiAlias,
              child: p.imageUrl != null
                  ? Image.network(
                      p.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.inventory_2_outlined,
                        size: 28,
                        color: Colors.grey.shade400,
                      ),
                    )
                  : Icon(Icons.inventory_2_outlined,
                      size: 28, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }

  // ── Empty state ─────────────────────────────────────────────────────────────

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: _primary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.favorite, color: _primary, size: 52),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: _primary,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: _primary.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.store, color: Colors.white, size: 30),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            Text(
              l10n.noSavedItemsTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.noSavedItemsDesc,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: widget.onExplore,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.black87,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.startExploring,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
