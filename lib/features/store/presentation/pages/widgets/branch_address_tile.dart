import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/features/store/domain/entities/store_entity.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';

class BranchAddressTile extends StatelessWidget {
  final StoreAddressEntity address;
  final VoidCallback onDirectionsTap;
  final Color primaryColor;

  const BranchAddressTile({
    super.key,
    required this.address,
    required this.onDirectionsTap,
    this.primaryColor = const Color(0xFF13EC5B),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.location_on, color: primaryColor, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.description,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  if (address.latitude != 0 && address.longitude != 0)
                    Builder(
                      builder: (context) {
                        try {
                          final locationCubit = BlocProvider.of<LocationCubit>(context, listen: false);
                          final dist = locationCubit.calculateDistanceToStore(
                            storeLatitude: address.latitude,
                            storeLongitude: address.longitude,
                          );
                          final text = dist < 1.0
                              ? '${(dist * 1000).round()} متر عن موقعك'
                              : '${dist.toStringAsFixed(1)} كم عن موقعك';
                          return Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Row(
                              children: [
                                const Icon(Icons.near_me, size: 12, color: Color(0xFF2563EB)),
                                const SizedBox(width: 4),
                                Text(
                                  text,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF2563EB),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        } catch (_) {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: const Icon(Icons.directions, color: Colors.blue, size: 26),
            onPressed: onDirectionsTap,
          )
        ],
      ),
    );
  }
}
