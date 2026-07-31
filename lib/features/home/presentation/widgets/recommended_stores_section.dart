import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/features/store/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/store/presentation/blocs/store_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/store/presentation/pages/store_details_page.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';

class RecommendedStoresSection extends StatelessWidget {
  final VoidCallback onSeeAllTap;

  const RecommendedStoresSection({super.key, required this.onSeeAllTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => sl<StoreBloc>()..add(LoadStoresEvent()),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.recommendedForYou,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF14532D), // green-900
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'أماكن آمنة لتناول الطعام تم التحقق منها لحالتك',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF9CA3AF), // gray-400
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: onSeeAllTap,
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF16A34A), // green-700
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    l10n.seeAll,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            BlocBuilder<StoreBloc, StoreState>(
              builder: (context, state) {
                if (state is StoreLoading || state is StoreInitial) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                if (state is StoreError) {
                  return const Center(child: Text('Error loading stores'));
                }
                if (state is StoreLoaded) {
                  final stores = state.stores;
                  if (stores.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Text(
                          'No stores available',
                          style: TextStyle(color: Colors.grey, fontFamily: 'Cairo'),
                        ),
                      ),
                    );
                  }

                  final displayStores = stores.take(2).toList();

                  return Column(
                    children: displayStores.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final store = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: _StoreCard(store: store, index: idx),
                      );
                    }).toList(),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreCard extends StatelessWidget {
  final StoreEntity store;
  final int index;

  const _StoreCard({required this.store, required this.index});

  String _getCategoryTag(String title) {
    if (title.contains('Gluten') || title.contains('حمدي')) {
      return 'خالٍ من الجلوتين';
    } else if (title.contains('KAJU') || title.contains('كاجو')) {
      return 'نباتي';
    } else if (title.contains('Tasty') || title.contains('صحي')) {
      return 'صحي وعضوي';
    }
    return 'طعام آمن';
  }

  String _getEmoji(int idx) {
    return idx == 0 ? '🥗' : '🍰';
  }

  LinearGradient _getThumbnailGradient(int idx) {
    if (idx == 0) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFD1FAE5), Color(0xFFA7F3D0)], // green gradient
      );
    }
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFEF9C3), Color(0xFFFDE68A)], // yellow gradient
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => StoreDetailsPage(store: store),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x1A22C55E)), // rgba(34,197,94,0.1)
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Thumbnail container
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: _getThumbnailGradient(index),
              ),
              child: Text(
                _getEmoji(index),
                style: const TextStyle(fontSize: 28),
              ),
            ),
            const SizedBox(width: 12),
            // Middle detail block
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.title,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      color: Color(0xFF1F2937), // gray-800
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (store.description != null)
                    Text(
                      store.description!,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF9CA3AF), // gray-400
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      // Amber rating badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFFEF9C3), Color(0xFFFDE68A)],
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, size: 12, color: Color(0xFF92400E)),
                            const SizedBox(width: 4),
                            Text(
                              store.rating,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF92400E), // amber-800
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Mint category tag
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5), // emerald-50
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _getCategoryTag(store.title),
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF10B981), // emerald-500 equivalent for readability
                          ),
                        ),
                      ),
                      // Distance badge if address is present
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
                                margin: const EdgeInsets.only(right: 6),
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
            // Forward chevron in RTL (pointing left)
            const Icon(
              Icons.chevron_left,
              color: Color(0xFFD1D5DB), // gray-300
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
