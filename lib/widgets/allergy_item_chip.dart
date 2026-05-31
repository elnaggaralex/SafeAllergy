import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';

class AllergyItemChip extends StatelessWidget {
  final String allergyName;
  final bool isWarning;

  const AllergyItemChip({
    super.key,
    required this.allergyName,
    this.isWarning = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final emoji = PreferencesService.getEmojiForAllergy(allergyName);
    final labelKey = PreferencesService.getLabelKeyForAllergy(allergyName);

    String localizedName = allergyName;
    switch (labelKey) {
      case 'dairy':
        localizedName = l10n.dairy;
        break;
      case 'peanuts':
        localizedName = l10n.peanuts;
        break;
      case 'eggs':
        localizedName = l10n.eggs;
        break;
      case 'shellfish':
        localizedName = l10n.shellfish;
        break;
      case 'soy':
        localizedName = l10n.soy;
        break;
      case 'treeNuts':
        localizedName = l10n.treeNuts;
        break;
      case 'gluten':
        localizedName = l10n.gluten;
        break;
      case 'other':
        localizedName = l10n.other;
        break;
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2E21) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isWarning
              ? Colors.red.withValues(alpha: 0.3)
              : (isDark ? const Color(0x3822C55E) : const Color(0x3822C55E)),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon tile
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: isWarning
                  ? const LinearGradient(
                      colors: [Color(0xFFFFEBEE), Color(0xFFFFCDD2)],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF0FDF4), Color(0xFFDCFCE7)],
                    ),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 8),
          // Label
          Text(
            localizedName,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: isWarning
                  ? (isDark ? Colors.red[300] : const Color(0xFFC62828))
                  : (isDark ? Colors.white : const Color(0xFF1F2937)),
            ),
          ),
          const SizedBox(width: 8),
          // Checkmark / warning badge
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isWarning
                  ? const LinearGradient(
                      colors: [Colors.red, Color(0xFFD32F2F)],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                    ),
            ),
            child: Icon(
              isWarning ? Icons.error_outline : Icons.check,
              color: Colors.white,
              size: 11,
            ),
          ),
        ],
      ),
    );
  }
}
