import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/features/store/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/product/domain/entities/product_entity.dart';
import 'package:safe_allergy/features/store/presentation/blocs/store_bloc.dart';
import 'package:safe_allergy/features/product/presentation/blocs/product_bloc.dart';
import 'package:safe_allergy/features/store/presentation/pages/store_details_page.dart';
import 'package:safe_allergy/features/product/presentation/pages/product_details_page.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/saved_service.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';

class DiscoverPage extends StatefulWidget {
  final VoidCallback? onBack;
  const DiscoverPage({super.key, this.onBack});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  static const _primary = Color(0xFF13EC5B);

  String _searchQuery = '';
  String _selectedCategory = 'الكل';
  final Set<String> _selectedFreeFrom = {};
  bool _safeOnly = false;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _categories = const [
    {'id': 'all', 'title': 'الكل', 'icon': '🏷️'},
    {'id': 'bakery', 'title': 'المخبوزات والخبز', 'icon': '🍞'},
    {'id': 'dairy', 'title': 'الألبان والبدائل', 'icon': '🥛'},
    {'id': 'snacks', 'title': 'السناكس والمسليات', 'icon': '🍿'},
    {'id': 'sweets', 'title': 'الحلويات والشوكولاتة', 'icon': '🍫'},
    {'id': 'pantry', 'title': 'المؤونة والحبوب', 'icon': '🌾'},
    {'id': 'beverages', 'title': 'المشروبات والعصائر', 'icon': '🧃'},
    {'id': 'frozen', 'title': 'الأغذية المجمدة', 'icon': '🍦'},
  ];

  final List<String> _freeFromOptions = const [
    'جلوتين',
    'ألبان',
    'مكسرات',
    'بيض',
    'صويا',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _activeFilterCount {
    int count = 0;
    if (_selectedCategory != 'الكل') count++;
    count += _selectedFreeFrom.length;
    if (_safeOnly) count++;
    return count;
  }

  bool _matchesCategory(ProductEntity product, String selectedCategory) {
    if (selectedCategory == 'الكل') return true;
    final catLower = selectedCategory.toLowerCase();

    if (product.category != null && product.category!.isNotEmpty) {
      if (product.category!.toLowerCase().contains(catLower) ||
          catLower.contains(product.category!.toLowerCase())) {
        return true;
      }
    }

    final nameLower = product.name.toLowerCase();
    final tagsLower = product.tags.map((t) => t.toLowerCase()).toList();

    if (selectedCategory.contains('المخبوزات') || selectedCategory.contains('الخبز')) {
      return nameLower.contains('خبز') || nameLower.contains('مخبوزات') || nameLower.contains('توست') || nameLower.contains('بسكويت') || tagsLower.contains('bakery') || tagsLower.contains('bread');
    } else if (selectedCategory.contains('الألبان') || selectedCategory.contains('البدائل')) {
      return nameLower.contains('حليب') || nameLower.contains('ألبان') || nameLower.contains('جبن') || nameLower.contains('لبن') || tagsLower.contains('dairy') || tagsLower.contains('milk');
    } else if (selectedCategory.contains('السناكس') || selectedCategory.contains('المسليات')) {
      return nameLower.contains('سناكس') || nameLower.contains('شيبس') || nameLower.contains('مقرمشات') || nameLower.contains('كاجو') || tagsLower.contains('snacks') || tagsLower.contains('chips');
    } else if (selectedCategory.contains('الحلويات') || selectedCategory.contains('الشوكولاتة')) {
      return nameLower.contains('حلوى') || nameLower.contains('شوكولاتة') || nameLower.contains('candy') || nameLower.contains('كاندي') || tagsLower.contains('sweets') || tagsLower.contains('candy');
    } else if (selectedCategory.contains('المؤونة') || selectedCategory.contains('الحبوب')) {
      return nameLower.contains('تونا') || nameLower.contains('أرز') || nameLower.contains('حبوب') || tagsLower.contains('pantry') || tagsLower.contains('cereal');
    } else if (selectedCategory.contains('المشروبات') || selectedCategory.contains('العصائر')) {
      return nameLower.contains('عصير') || nameLower.contains('مشروب') || nameLower.contains('شاي') || tagsLower.contains('beverage') || tagsLower.contains('drink');
    } else if (selectedCategory.contains('المجمدة')) {
      return nameLower.contains('مجمد') || nameLower.contains('آيس كريم') || tagsLower.contains('frozen');
    }

    return false;
  }

  List<ProductEntity> _filterProducts(List<ProductEntity> allProducts) {
    return allProducts.where((product) {
      if (_searchQuery.trim().isNotEmpty) {
        final query = _searchQuery.trim().toLowerCase();
        final matchesName = product.name.toLowerCase().contains(query);
        final matchesBrand = product.brand.toLowerCase().contains(query);
        if (!matchesName && !matchesBrand) return false;
      }

      if (!_matchesCategory(product, _selectedCategory)) {
        return false;
      }

      if (_selectedFreeFrom.isNotEmpty) {
        final pFreeFrom = product.freeFrom.map((f) => f.toLowerCase()).toList();
        final pTags = product.tags.map((t) => t.toLowerCase()).toList();

        for (final filter in _selectedFreeFrom) {
          final fLower = filter.toLowerCase();
          final hasFreeFrom = pFreeFrom.any((f) => f.contains(fLower));
          final hasTag = pTags.any((t) => t.contains(fLower));
          if (!hasFreeFrom && !hasTag) return false;
        }
      }

      if (_safeOnly && !product.isSafe) {
        return false;
      }

      return true;
    }).toList();
  }

  void _showFilterBottomSheet(AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '⚡ تصفية المنتجات المتقدمة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _selectedCategory = 'الكل';
                            _selectedFreeFrom.clear();
                            _safeOnly = false;
                          });
                          setModalState(() {});
                        },
                        child: const Text(
                          'إعادة ضبط',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'التصنيف الغذائي',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((cat) {
                      final isSel = _selectedCategory == cat['title'];
                      return ChoiceChip(
                        showCheckmark: false,
                        avatar: Text(cat['icon']!),
                        label: Text(
                          cat['title']!,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                            color: isSel ? Colors.white : const Color(0xFF374151),
                          ),
                        ),
                        selected: isSel,
                        selectedColor: const Color(0xFF16A34A),
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = selected ? cat['title']! : 'الكل';
                          });
                          setModalState(() {});
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'خالٍ من (الحساسية)',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _freeFromOptions.map((option) {
                      final isSel = _selectedFreeFrom.contains(option);
                      return FilterChip(
                        showCheckmark: true,
                        label: Text(
                          'خالٍ من $option',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                            color: isSel ? Colors.white : const Color(0xFF374151),
                          ),
                        ),
                        selected: isSel,
                        selectedColor: const Color(0xFF16A34A),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedFreeFrom.add(option);
                            } else {
                              _selectedFreeFrom.remove(option);
                            }
                          });
                          setModalState(() {});
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'المنتجات الآمنة وملائمة لحسابي فقط',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    value: _safeOnly,
                    activeThumbColor: const Color(0xFF16A34A),
                    activeTrackColor: const Color(0xFFDCFCE7),
                    onChanged: (val) {
                      setState(() => _safeOnly = val);
                      setModalState(() {});
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF16A34A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'تطبيق التصفية',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<StoreBloc>()..add(LoadStoresEvent()),
        ),
        BlocProvider(
          create: (context) => sl<ProductBloc>()..add(LoadProductsEvent()),
        ),
      ],
      child: Builder(
        builder: (context) => DefaultTabController(
          length: 2,
          child: Scaffold(
            backgroundColor: const Color(0xFFF6F8F6),
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new, 
                  color: Colors.black87
                ),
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
              bottom: TabBar(
                indicatorColor: _primary,
                labelColor: _primary,
                unselectedLabelColor: Colors.grey,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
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
            body: TabBarView(
              children: [_buildRestaurantsTab(l10n), _buildProductsTab(l10n)],
            ),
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
                      'No stores found.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              ...stores.map(
                (r) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: FutureBuilder<bool>(
                    future: SavedService.isStoreSaved(r.title),
                    builder: (context, savedSnapshot) {
                      return _buildRestaurantCard(
                        l10n,
                        r,
                        savedSnapshot.data ?? false,
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildProductsTab(AppLocalizations l10n) {
    return Column(
      children: [
        // Search & Filter Header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 13.5),
                    decoration: InputDecoration(
                      hintText: 'ابحث عن منتج آمن أو علامة تجارية...',
                      hintStyle: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        color: Colors.grey.shade400,
                      ),
                      prefixIcon: const Icon(Icons.search, color: Color(0xFF16A34A), size: 20),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  InkWell(
                    onTap: () => _showFilterBottomSheet(l10n),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _activeFilterCount > 0
                            ? const Color(0xFF16A34A)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _activeFilterCount > 0
                              ? const Color(0xFF16A34A)
                              : Colors.grey.shade200,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.tune_rounded,
                        color: _activeFilterCount > 0
                            ? Colors.white
                            : const Color(0xFF374151),
                        size: 22,
                      ),
                    ),
                  ),
                  if (_activeFilterCount > 0)
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                        child: Text(
                          '$_activeFilterCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),

        // Categories Bar
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: _categories.map((cat) {
              final isSelected = _selectedCategory == cat['title'];
              return Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: ChoiceChip(
                  showCheckmark: false,
                  avatar: Text(cat['icon']!),
                  label: Text(
                    cat['title']!,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12.5,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? Colors.white : const Color(0xFF374151),
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: const Color(0xFF16A34A),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFF16A34A)
                          : Colors.grey.shade200,
                    ),
                  ),
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = selected ? cat['title']! : 'الكل';
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ),

        // Product Stream / List
        Expanded(
          child: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              if (state is ProductLoading || state is ProductInitial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is ProductError) {
                return Center(child: Text('Error: ${state.message}'));
              }
              if (state is ProductLoaded) {
                final allProducts = state.products;
                final products = _filterProducts(allProducts);

                if (products.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off_rounded, size: 56, color: Colors.grey),
                          const SizedBox(height: 12),
                          const Text(
                            'لم نجد منتجات تطابق البحث أو التصفية الحالية.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                                _searchQuery = '';
                                _selectedCategory = 'الكل';
                                _selectedFreeFrom.clear();
                                _safeOnly = false;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF16A34A),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'إلغاء التصفية',
                              style: TextStyle(fontFamily: 'Cairo', color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final p = products[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: FutureBuilder<bool>(
                        future: SavedService.isProductSaved(p.barcode),
                        builder: (context, savedSnapshot) {
                          return _buildProductCard(
                            l10n,
                            p,
                            savedSnapshot.data ?? false,
                          );
                        },
                      ),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRestaurantCard(
    AppLocalizations l10n,
    StoreEntity store,
    bool isSaved,
  ) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => StoreDetailsPage(store: store),
        ),
      ),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: store.imageUrl != null && store.imageUrl!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: store.imageUrl!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        width: 64,
                        height: 64,
                        color: Colors.grey.shade100,
                        child: const Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 64,
                        height: 64,
                        color: Colors.grey.shade200,
                        child: Icon(Icons.store, color: Colors.grey.shade400),
                      ),
                    )
                  : Container(
                      width: 64,
                      height: 64,
                      color: Colors.grey.shade200,
                      child: Icon(Icons.store, color: Colors.grey.shade400),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    store.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (store.description != null)
                    Text(
                      store.description!,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        store.rating,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Builder(
                        builder: (context) {
                          if (store.addresses != null && store.addresses!.isNotEmpty) {
                            final addr = store.addresses!.first;
                            if (addr.latitude != 0 && addr.longitude != 0) {
                              final dist = context.read<LocationCubit>().calculateDistanceToStore(
                                    storeLatitude: addr.latitude,
                                    storeLongitude: addr.longitude,
                                  );
                              final text = dist < 1.0
                                  ? '${(dist * 1000).round()} م'
                                  : '${dist.toStringAsFixed(1)} كم';
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.near_me, size: 10, color: Color(0xFF3B82F6)),
                                    const SizedBox(width: 2),
                                    Text(
                                      text,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF2563EB),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey[300],
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    AppLocalizations l10n,
    ProductEntity product,
    bool isSaved,
  ) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ProductDetailsPage(product: product),
        ),
      ),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: product.imageUrl != null && product.imageUrl!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: product.imageUrl!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        width: 64,
                        height: 64,
                        color: Colors.grey.shade100,
                        child: const Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 64,
                        height: 64,
                        color: Colors.grey.shade200,
                        child: Icon(Icons.inventory_2_outlined, color: Colors.grey.shade400),
                      ),
                    )
                  : Container(
                      width: 64,
                      height: 64,
                      color: Colors.grey.shade200,
                      child: Icon(Icons.inventory_2_outlined, color: Colors.grey.shade400),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.brand,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (product.tags.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: product.tags
                          .take(2)
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: _primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                tag,
                                style: const TextStyle(
                                  fontSize: 10,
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
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey[300],
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
