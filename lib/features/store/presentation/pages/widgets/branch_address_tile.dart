import 'package:flutter/material.dart';
import 'package:safe_allergy/features/store/domain/entities/store_entity.dart';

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
              child: Text(
                address.description,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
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
