import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import 'package:safe_allergy/features/home/presentation/blocs/resource_bloc.dart';
import 'home_header.dart';
import 'scan_now_card.dart';
import 'allergy_profile_section.dart';
import 'environmental_status_card.dart';
import 'recommended_stores_section.dart';
import 'latest_tips_card.dart';
import 'sources_banner.dart';

import 'package:safe_allergy/features/home/presentation/blocs/pollen_bloc.dart';

class SectionDivider extends StatelessWidget {
  const SectionDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Color(0x2622C55E), // rgba(34,197,94,0.15)
            Colors.transparent,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }
}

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
    return Stack(
      children: [
        // Background Ambient Layer
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF0FDF4),
                  Color(0xFFE8F5E9),
                  Color(0xFFF7FEF9),
                ],
                stops: [0.0, 0.4, 1.0],
              ),
            ),
          ),
        ),
        // Ambient Orb Top-Right
        Positioned(
          top: -80,
          right: -60,
          width: 260,
          height: 260,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF22C55E).withValues(alpha: 0.18),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.7],
              ),
            ),
          ),
        ),
        // Ambient Orb Bottom-Left
        Positioned(
          bottom: 100,
          left: -80,
          width: 220,
          height: 220,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF10B981).withValues(alpha: 0.13),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.7],
              ),
            ),
          ),
        ),
        // Content list
        SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeHeader(onProfileTap: onProfileTap),
                const ScanNowCard(),
                const SectionDivider(),
                const AllergyProfileSection(),
                const SectionDivider(),
                BlocProvider(
                  create: (context) {
                    final locale = Localizations.localeOf(context).languageCode;
                    return sl<PollenBloc>()
                      ..add(FetchPollenForecastEvent(languageCode: locale));
                  },
                  child: const EnvironmentalStatusCard(),
                ),
                const SectionDivider(),
                RecommendedStoresSection(onSeeAllTap: onExploreTap),
                const SectionDivider(),
                BlocProvider(
                  create: (context) => sl<ResourceBloc>()..add(LoadResourcesEvent()),
                  child: const LatestTipsSection(),
                ),
                const SectionDivider(),
                const SourcesBanner(),
                const SizedBox(height: 100), // Space for bottom nav
              ],
            ),
          ),
        ),
      ],
    );
  }
}
