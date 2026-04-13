import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/widgets/allergy_item_chip.dart';
import 'package:safe_allergy/screens/allergy_selection_screen.dart';

class AllergyProfileSection extends StatefulWidget {
  const AllergyProfileSection({super.key});

  @override
  State<AllergyProfileSection> createState() => _AllergyProfileSectionState();
}

class _AllergyProfileSectionState extends State<AllergyProfileSection> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.allergyProfile,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Colors.black54,
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            const AllergySelectionScreen(isEditing: true),
                      ),
                    );
                    setState(() {}); // Refresh after editing
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF10C44B),
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    l10n.edit,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                ...PreferencesService.selectedAllergies.map((allergy) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: AllergyItemChip(allergyName: allergy),
                  );
                }),
                const SizedBox(width: 8),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade400,
                      style: BorderStyle.none,
                    ),
                  ),
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              const AllergySelectionScreen(isEditing: true),
                        ),
                      );
                      setState(() {}); // Refresh after editing
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      side: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                        strokeAlign: BorderSide.strokeAlignInside,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    icon: const Icon(Icons.add, size: 18, color: Colors.grey),
                    label: Text(
                      l10n.add,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
