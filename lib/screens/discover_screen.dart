import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/features/home/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/home/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/home/presentation/blocs/store_bloc.dart';
import 'package:safe_allergy/features/home/presentation/blocs/product_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:safe_allergy/services/firestore_service.dart';
import 'package:safe_allergy/screens/store_details_screen.dart';
import 'package:safe_allergy/screens/product_details_screen.dart';

class DiscoverScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const DiscoverScreen({super.key, this.onBack});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  static const _primary = Color(0xFF13EC5B);
  final FirestoreService _firestoreService = FirestoreService();

  // Static data for seeding
  static const _initialRestaurants = [
    {
      'title': 'ذا هيلثي كيتشن',
      'subtitle': 'مخبز إيطالي، صحي',
      'rating': '4.8',
      'reviews': '(120+ reviews)',
      'distance': '0.8 mi',
      'address': '123 شارع السلام، مدينة الغذاء',
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAMeZBHAFZRmT0BoM8bZRU8ohzw5GgVdaCnQgpKbUbQeoQvZwCyfsfpu2ZkTJITFgigpjibAd8zRGM0V3doTobDX-U3v_bOZSnF319tucPuwTWwIWXEp8KOTs7kbdvsqCKU7-dtmcIhZrw0YtLhXtm8z5IHs-Nm__aHFzxqmTMTEZQFJGHDMiozW69WVEQ08Zr7B7k6x5suwpyMFvMclxEEbkMTEkUzUo57-l68Fko6PkbcUUW-yMbZSf-GjRt7MnNsploJnxtbJrs',
      'isVerified': true,
      'menuItems': [
        {
          'name': 'بيني خالية من الجلوتين',
          'description': 'معكرونة من الذرة مع صلصة الطماطم والريحان العضوية. خالية من المكسرات.',
          'isSafe': true,
          'imageUrl': 'https://images.unsplash.com/photo-1563379091339-03b21bc4a4f8?q=80&w=400&auto=format&fit=crop',
        },
        {
          'name': 'سلطة الحديقة الصيفية',
          'description': 'خضروات طازجة منتقاة يدوياً، خل بلسميك، وبذور. محضرة في منشأة خالية من المكسرات.',
          'isSafe': true,
          'imageUrl': 'https://images.unsplash.com/photo-1540420773420-3366772f4999?q=80&w=400&auto=format&fit=crop',
        },
        {
          'name': 'فوكاتشيا إكليل الجبل',
          'description': 'مخبوزة في فرن متخصص خالٍ من الصويا. مضاف إليها زيت الزيتون والأعشاب الطازجة.',
          'isSafe': true,
          'imageUrl': 'https://images.unsplash.com/photo-1573140401532-c70cae734685?q=80&w=400&auto=format&fit=crop',
        },
        {
          'name': 'شوربة مينيستروني كلاسيكية',
          'description': 'مرق خضروات مع بقوليات موسمية. لم تستخدم زيوت المكسرات.',
          'isSafe': true,
          'imageUrl': 'https://images.unsplash.com/photo-1547592166-23ac45744acd?q=80&w=400&auto=format&fit=crop',
        },
      ],
    },
    {
      'title': 'The Wheatless Kitchen',
      'subtitle': 'خالٍ من الجلوتين، عضوي',
      'rating': '4.7',
      'reviews': '(85 reviews)',
      'distance': '1.2 mi',
      'address': 'حي النرجس، الرياض',
      'imageUrl': 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=400&auto=format&fit=crop',
      'isVerified': true,
      'menuItems': [],
    },
  ];

  static const _initialProducts = [
    {
      'name': 'حليب عضوي',
      'brand': 'نادك',
      'barcode': '6281001000010',
      'tags': ['خالٍ من المكسرات', 'عضوي'],
    },
    {
      'name': 'بسكويت الشوفان',
      'brand': 'دايجستف',
      'barcode': '5000168010010',
      'tags': ['خالٍ من الفول السوداني'],
    },
  ];

  Future<void> _seedDatabase() async {
    try {
      final restaurantsSnapshot = await _firestoreService.getStoresOnce();
      for (var data in _initialRestaurants) {
        if (!restaurantsSnapshot.any((r) => r.title == data['title'])) {
          final menuItems = (data['menuItems'] as List<Map<String, dynamic>>?) ?? [];
          final restaurantData = Map<String, dynamic>.from(data)..remove('menuItems');
          
          final docRef = await _firestoreService.createStore(restaurantData);
          if (menuItems.isNotEmpty) {
            await _firestoreService.seedMenuItems(docRef.id, menuItems);
          }
        }
      }
      
      final productsSnapshot = await _firestoreService.getProductsOnce();
      for (var productData in _initialProducts) {
        if (!productsSnapshot.any((p) => p.barcode == productData['barcode'])) {
          await _firestoreService.seedProducts([productData]);
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Database seeded successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error seeding database: $e')),
        );
      }
    }
  }

  Future<void> _toggleSaveRestaurant(StoreEntity store) async {
    final r = SavedStore(
      title: store.title,
      subtitle: '${store.subtitle} • ${store.distance}',
      rating: store.rating,
      distance: store.distance,
    );
    await SavedService.toggleStore(r);
    if (mounted) setState(() {});
  }

  Future<void> _toggleSaveProduct(ProductEntity product) async {
    final p = SavedProduct(
      name: product.name,
      brand: product.brand,
      imageUrl: product.imageUrl,
      barcode: product.barcode,
      tags: product.tags,
    );
    await SavedService.toggleProduct(p);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<StoreBloc>()..add(LoadStoresEvent())),
        BlocProvider(create: (context) => sl<ProductBloc>()..add(LoadProductsEvent())),
      ],
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: const Color(0xFFF6F8F6),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
              onPressed: () {
                if (widget.onBack != null) {
                  widget.onBack!();
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
            title: Text(
              l10n.safePlacesFinder,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.cloud_upload, color: _primary),
                tooltip: 'Seed Database',
                onPressed: _seedDatabase,
              ),
            ],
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
          body: TabBarView(
            children: [
              _buildRestaurantsTab(l10n),
              _buildProductsTab(l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantsTab(AppLocalizations l10n) {
    return BlocBuilder<StoreBloc, StoreState>(
      builder: (context, state) {
        if (state is StoreLoading || state is StoreInitial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is StoreError) {
          return Center(child: Text('Error: ${state.message}'));
        }
        if (state is StoreLoaded) {
          final stores = state.stores;

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            children: [
              if (stores.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No stores found.\nTap the cloud icon above to seed the data.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              ...stores.map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: FutureBuilder<bool>(
                      future: SavedService.isStoreSaved(r.title),
                      builder: (context, savedSnapshot) {
                        return _buildRestaurantCard(
                            l10n, r, savedSnapshot.data ?? false);
                      },
                    ),
                  )),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildProductsTab(AppLocalizations l10n) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading || state is ProductInitial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ProductError) {
          return Center(child: Text('Error: ${state.message}'));
        }
        if (state is ProductLoaded) {
          final products = state.products;

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            children: [
              if (products.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No products found.\nTap the cloud icon above to seed the data.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              ...products.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: FutureBuilder<bool>(
                      future: SavedService.isProductSaved(p.barcode),
                      builder: (context, savedSnapshot) {
                        return _buildProductCard(
                            l10n, p, savedSnapshot.data ?? false);
                      },
                    ),
                  )),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildRestaurantCard(
      AppLocalizations l10n, StoreEntity store, bool isSaved) {
    final title = store.title;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => StoreDetailsScreen(store: store),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge
                  if (store.isVerified)
                    Row(
                      children: [
                        const Icon(Icons.verified, color: _primary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          l10n.safeFoodVerified,
                          style: const TextStyle(
                            color: _primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(store.rating,
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 13)),
                      const SizedBox(width: 4),
                      Text(store.reviews,
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 12)),
                      Text(' • ${store.distance}',
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: const Size(0, 36),
                        ),
                        child: Text(
                          l10n.viewDetails,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _toggleSaveRestaurant(store),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isSaved
                                ? _primary.withValues(alpha: 0.12)
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                            color: isSaved ? _primary : Colors.blueGrey,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: (store.imageUrl != null && store.imageUrl!.isNotEmpty)
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        store.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.store,
                            size: 32,
                            color: Colors.grey.shade400),
                      ),
                    )
                  : Icon(Icons.store, size: 32, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(AppLocalizations l10n, ProductEntity product, bool isSaved) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(
              product: product,
            ),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.brand,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  if (product.tags.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: product.tags
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: _primary.withValues(alpha: 0.1),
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
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailsScreen(
                                product: product,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: const Size(0, 36),
                        ),
                        child: Text(
                          l10n.viewDetails,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _toggleSaveProduct(product),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isSaved
                                ? _primary.withValues(alpha: 0.12)
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                            color: isSaved ? _primary : Colors.blueGrey,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              clipBehavior: Clip.antiAlias,
              child: product.imageUrl != null
                  ? Image.network(
                      product.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.inventory_2_outlined,
                        size: 32,
                        color: Colors.grey.shade400,
                      ),
                    )
                  : Icon(Icons.inventory_2_outlined,
                      size: 32, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }
}
