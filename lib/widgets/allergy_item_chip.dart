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
    final color = isWarning ? Colors.red : const Color(0xFF10C44B);
    final icon = isWarning ? Icons.error_outline : Icons.check_circle;

    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2E21) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isWarning
              ? Colors.red.withValues(alpha: 0.3)
              : (isDark ? Colors.grey[800]! : Colors.grey.shade200),
          width: isWarning ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Text(
            localizedName,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: isWarning
                  ? (isDark ? Colors.red[300] : Colors.red[700])
                  : (isDark ? Colors.white : Colors.black87),
            ),
          ),
          const SizedBox(width: 8),
          Icon(icon, color: color, size: 18),
        ],
      ),
    );
  }
}
