import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/features/home/domain/entities/pollen_forecast.dart';
import 'package:safe_allergy/features/home/presentation/blocs/pollen_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';
import 'package:safe_allergy/core/presentation/blocs/location_state.dart';

class EnvironmentalStatusCard extends StatefulWidget {
  const EnvironmentalStatusCard({super.key});

  @override
  State<EnvironmentalStatusCard> createState() => _EnvironmentalStatusCardState();
}

class _EnvironmentalStatusCardState extends State<EnvironmentalStatusCard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final locState = context.read<LocationCubit>().state;
      final locale = Localizations.localeOf(context).languageCode;
      if (locState is LocationLoaded) {
        context.read<PollenBloc>().add(
          FetchPollenForecastEvent(
            latitude: locState.latitude,
            longitude: locState.longitude,
            languageCode: locale,
          ),
        );
      } else {
        context.read<PollenBloc>().add(
          FetchPollenForecastEvent(languageCode: locale),
        );
      }
    });
  }

  Color _getRiskColor(String category) {
    switch (category.toUpperCase()) {
      case 'VERY_LOW':
      case 'LOW':
        return const Color(0xFF16A34A); // Green
      case 'MODERATE':
        return const Color(0xFFD97706); // Amber
      case 'HIGH':
        return const Color(0xFFEA580C); // Orange
      case 'VERY_HIGH':
        return const Color(0xFFDC2626); // Red
      default:
        return const Color(0xFF16A34A);
    }
  }

  String _getRiskText(AppLocalizations l10n, String category) {
    switch (category.toUpperCase()) {
      case 'VERY_LOW':
        return l10n.pollenRiskVeryLow;
      case 'LOW':
        return l10n.pollenRiskLow;
      case 'MODERATE':
        return l10n.pollenRiskModerate;
      case 'HIGH':
        return l10n.pollenRiskHigh;
      case 'VERY_HIGH':
        return l10n.pollenRiskVeryHigh;
      default:
        return l10n.pollenRiskLow;
    }
  }

  String _getPollenTypeName(AppLocalizations l10n, String code) {
    switch (code.toUpperCase()) {
      case 'TREE':
        return l10n.pollenTypeTree;
      case 'GRASS':
        return l10n.pollenTypeGrass;
      case 'WEED':
        return l10n.pollenTypeWeed;
      default:
        return code;
    }
  }

  void _showPollenDetailsSheet(BuildContext context, PollenForecast forecast) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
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
                children: [
                  Text(
                    '🌿 ${l10n.pollenDetailsTitle}',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF111827),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '${l10n.pollenIndex}: ${forecast.overallIndex}/5 (${_getRiskText(l10n, forecast.overallCategory)})',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _getRiskColor(forecast.overallCategory),
                ),
              ),
              const SizedBox(height: 16),
              // Pollen Types List
              Column(
                children: forecast.pollenTypes.map((type) {
                  final riskColor = _getRiskColor(type.category);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: riskColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: riskColor.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _getPollenTypeName(l10n, type.code),
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : const Color(0xFF1F2937),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: riskColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${_getRiskText(l10n, type.category)} (${type.indexValue}/5)',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (type.healthRecommendations.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          ...type.healthRecommendations.map(
                            (rec) => Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                                  Expanded(
                                    child: Text(
                                      rec,
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 12,
                                        color: isDark ? Colors.grey[300] : const Color(0xFF4B5563),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              // Plant info section if present
              if (forecast.plants.isNotEmpty) ...[
                Text(
                  '🌱 active plants',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: forecast.plants.map((plant) {
                    return Chip(
                      label: Text(
                        '${plant.displayName} (${plant.indexValue}/5)',
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 11),
                      ),
                      backgroundColor: isDark ? Colors.grey[800] : Colors.grey[100],
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final selectedAllergies = PreferencesService.selectedAllergies;
    final hasDust = selectedAllergies.contains('Dust Mites');
    final hasPollen = selectedAllergies.contains('Pollen');
    final hasMold = selectedAllergies.contains('Mold');

    final cardBgColor = isDark ? const Color(0xFF1B2B20) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF111827);
    final subTextColor = isDark ? Colors.grey[400]! : const Color(0xFF4B5563);
    final warningBgColor = isDark ? const Color(0xFF3B2D1B) : const Color(0xFFFFFBEB);
    final warningBorderColor = isDark ? const Color(0xFF78350F) : const Color(0xFFFDE68A);
    final warningTextColor = isDark ? const Color(0xFFFDE68A) : const Color(0xFFB45309);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.environmentalStatus,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : const Color(0xFF111827),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                '🌤️',
                style: TextStyle(fontSize: 16),
              ),
              const Spacer(),
              BlocBuilder<LocationCubit, LocationState>(
                builder: (context, locState) {
                  String label = 'جاري التحميل...';
                  IconData icon = Icons.location_searching;
                  Color color = isDark ? Colors.grey[400]! : const Color(0xFF16A34A);

                  if (locState is LocationLoaded) {
                    label = locState.cityName ?? 'موقعك الحالي';
                    icon = Icons.location_on;
                    if (locState.isFallback) {
                      label = '$label (افتراضي)';
                    }
                  } else if (locState is LocationPermissionDenied || locState is LocationDisabled) {
                    label = 'حدد الموقع';
                    icon = Icons.location_off;
                    color = Colors.orange;
                  }

                  return InkWell(
                    onTap: () {
                      final locale = Localizations.localeOf(context).languageCode;
                      context.read<LocationCubit>().fetchUserLocation(locale: locale);
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: color.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icon, size: 13, color: color),
                          const SizedBox(width: 4),
                          Text(
                            label,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBgColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? Colors.grey[800]! : const Color(0x1A22C55E),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: BlocListener<LocationCubit, LocationState>(
              listener: (context, locState) {
                if (locState is LocationLoaded) {
                  final locale = Localizations.localeOf(context).languageCode;
                  context.read<PollenBloc>().add(
                    FetchPollenForecastEvent(
                      latitude: locState.latitude,
                      longitude: locState.longitude,
                      languageCode: locale,
                    ),
                  );
                }
              },
              child: BlocBuilder<PollenBloc, PollenState>(
              builder: (context, state) {
                if (state is PollenLoading) {
                  return const SizedBox(
                    height: 100,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                PollenForecast forecast;
                if (state is PollenLoaded) {
                  forecast = state.forecast;
                } else {
                  // Fallback state if error or initial
                  forecast = PollenForecast(
                    regionCode: 'EG',
                    date: DateTime.now(),
                    pollenTypes: const [],
                    plants: const [],
                  );
                }

                final overallCategory = forecast.overallCategory;
                final overallColor = _getRiskColor(overallCategory);

                String alertText = '';
                if (hasDust || hasPollen || hasMold) {
                  final List<String> activeAlerts = [];
                  if (hasDust) activeAlerts.add(l10n.dustAlert);
                  if (hasPollen) {
                    activeAlerts.add('${l10n.pollenAlert} (${_getRiskText(l10n, overallCategory)})');
                  }
                  if (hasMold) activeAlerts.add(l10n.moldAlert);
                  alertText = activeAlerts.join('\n');
                } else {
                  alertText = l10n.dustAlert;
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (!isRtl) ...[
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF3B2F1B) : const Color(0xFFFEF9C3),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.wb_sunny_rounded,
                              color: isDark ? const Color(0xFFF59E0B) : const Color(0xFFD97706),
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '24°C - ${l10n.sunny}',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: overallColor.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      _getRiskText(l10n, overallCategory),
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: overallColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.humidity(45),
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: subTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isRtl) ...[
                          const SizedBox(width: 12),
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF3B2F1B) : const Color(0xFFFEF9C3),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.wb_sunny_rounded,
                              color: isDark ? const Color(0xFFF59E0B) : const Color(0xFFD97706),
                              size: 26,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Pollen Quick Chips
                    if (forecast.pollenTypes.isNotEmpty) ...[
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: forecast.pollenTypes.map((type) {
                          final color = _getRiskColor(type.category);
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: color.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.circle, size: 8, color: color),
                                const SizedBox(width: 4),
                                Text(
                                  '${_getPollenTypeName(l10n, type.code)}: ${_getRiskText(l10n, type.category)}',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: isDark ? Colors.white : const Color(0xFF374151),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => _showPollenDetailsSheet(context, forecast),
                        child: Text(
                          'ℹ️ ${l10n.healthRecommendations}',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                    if (alertText.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: warningBgColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: warningBorderColor,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          alertText,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: warningTextColor,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ],
    ),
  );
  }
}
