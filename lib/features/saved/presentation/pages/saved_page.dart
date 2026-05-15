import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/features/product/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/store/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/store/presentation/pages/store_details_page.dart';
import 'package:safe_allergy/features/product/presentation/pages/product_details_page.dart';
import 'package:safe_allergy/services/saved_service.dart';
import '../blocs/saved_bloc.dart';
import '../blocs/saved_event.dart';
import '../blocs/saved_state.dart';
import '../widgets/saved_store_tile.dart';
import '../widgets/saved_product_tile.dart';
import '../widgets/saved_empty_state.dart';

class SavedPage extends StatelessWidget {
  final VoidCallback? onExplore;
  const SavedPage({super.key, this.onExplore});

  static const _primary = Color(0xFF13EC5B);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => sl<SavedBloc>()..add(LoadSavedItemsEvent()),
      child: DefaultTabController(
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
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.storefront_outlined),
                      const SizedBox(width: 8),
                      Text(l10n.stores),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_bag_outlined),
                      const SizedBox(width: 8),
                      Text(l10n.products),
                    ],
                  ),
                ),
              ],
            ),
          ),
          body: BlocBuilder<SavedBloc, SavedState>(
            builder: (context, state) {
              if (state is SavedLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is SavedError) {
                return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
              } else if (state is SavedLoaded) {
                return TabBarView(
                  children: [
                    _buildRestaurantsTab(context, state.stores, l10n),
                    _buildProductsTab(context, state.products, l10n),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantsTab(BuildContext context, List<SavedStore> stores, AppLocalizations l10n) {
    if (stores.isEmpty) {
      return SavedEmptyState(onExplore: onExplore ?? () {}, primaryColor: _primary);
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: stores.length,
      itemBuilder: (context, index) {
        final r = stores[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Dismissible(
            key: Key('store_${r.title}'),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              context.read<SavedBloc>().add(UnsaveStoreEvent(r.title));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${r.title} removed'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: Colors.red.shade400,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.white),
            ),
            child: SavedStoreTile(
              store: r,
              onTap: () => _openRestaurantDetails(context, r),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductsTab(BuildContext context, List<SavedProduct> products, AppLocalizations l10n) {
    if (products.isEmpty) {
      return SavedEmptyState(onExplore: onExplore ?? () {}, primaryColor: _primary);
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Dismissible(
            key: Key('product_${p.barcode}'),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              context.read<SavedBloc>().add(UnsaveProductEvent(p.barcode));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${p.name} removed'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: Colors.red.shade400,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.white),
            ),
            child: SavedProductTile(
              product: p,
              primaryColor: _primary,
              onTap: () => _openProductDetails(context, p),
            ),
          ),
        );
      },
    );
  }

  void _openRestaurantDetails(BuildContext context, SavedStore r) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StoreDetailsPage(
          store: StoreEntity(
            id: '',
            title: r.title,
            rating: r.rating,
            description: r.description,
          ),
        ),
      ),
    );
  }

  void _openProductDetails(BuildContext context, SavedProduct p) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsPage(
          product: ProductEntity(
            id: p.barcode,
            name: p.name,
            brand: p.brand,
            imageUrl: p.imageUrl,
            barcode: p.barcode,
            tags: p.tags,
            isSafe: true,
            freeFrom: [],
          ),
        ),
      ),
    );
  }
}
