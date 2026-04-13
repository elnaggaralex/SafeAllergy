import 'package:flutter/material.dart';
import 'widgets/home_header.dart';
import 'widgets/scan_now_card.dart';
import 'widgets/allergy_profile_section.dart';
import 'widgets/recommended_stores_section.dart';
import 'widgets/latest_tips_card.dart';

class HomeContent extends StatelessWidget {
  final VoidCallback onProfileTap;
  final VoidCallback onExploreTap;

  const HomeContent({
    super.key,
    required this.onProfileTap,
    required this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(onProfileTap: onProfileTap),
            const ScanNowCard(),
            const AllergyProfileSection(),
            RecommendedStoresSection(onSeeAllTap: onExploreTap),
            const LatestTipsSection(),
            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),
    );
  }
}
