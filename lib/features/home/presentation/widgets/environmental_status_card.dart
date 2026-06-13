import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';

class EnvironmentalStatusCard extends StatelessWidget {
  const EnvironmentalStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    
    final selectedAllergies = PreferencesService.selectedAllergies;
    final hasDust = selectedAllergies.contains('Dust Mites');
    final hasPollen = selectedAllergies.contains('Pollen');
    final hasMold = selectedAllergies.contains('Mold');
    
    String alertText = '';
    if (hasDust || hasPollen || hasMold) {
      final List<String> activeAlerts = [];
      if (hasDust) activeAlerts.add(l10n.dustAlert);
      if (hasPollen) activeAlerts.add(l10n.pollenAlert);
      if (hasMold) activeAlerts.add(l10n.moldAlert);
      alertText = activeAlerts.join('\n');
    } else {
      // Default warning as shown in mockup
      alertText = l10n.dustAlert;
    }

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
            child: Column(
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
                          Text(
                            '24°C - ${l10n.sunny}',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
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
                if (alertText.isNotEmpty) ...[
                  const SizedBox(height: 16),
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
            ),
          ),
        ],
      ),
    );
  }
}
