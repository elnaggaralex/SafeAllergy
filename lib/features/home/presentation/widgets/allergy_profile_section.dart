import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/features/allergy/presentation/pages/allergy_selection_page.dart';

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius;
  final double dashWidth;
  final double dashGap;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.radius = 14.0,
    this.dashWidth = 5.0,
    this.dashGap = 4.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(
          strokeWidth / 2,
          strokeWidth / 2,
          size.width - strokeWidth,
          size.height - strokeWidth,
        ),
        Radius.circular(radius),
      ));

    final dashPath = Path();
    for (final pathMetric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final length = dashWidth;
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + length),
          Offset.zero,
        );
        distance += length + dashGap;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.radius != radius ||
      oldDelegate.dashWidth != dashWidth ||
      oldDelegate.dashGap != dashGap;
}

class AllergyProfileSection extends StatefulWidget {
  const AllergyProfileSection({super.key});

  @override
  State<AllergyProfileSection> createState() => _AllergyProfileSectionState();
}

class _AllergyProfileSectionState extends State<AllergyProfileSection> {
  String _getAllergyLabel(BuildContext context, Map<String, dynamic> allergy) {
    final l10n = AppLocalizations.of(context)!;
    final key = allergy['labelKey'] as String;
    switch (key) {
      case 'dairy': return l10n.dairy;
      case 'peanuts': return l10n.peanuts;
      case 'eggs': return l10n.eggs;
      case 'shellfish': return l10n.shellfish;
      case 'soy': return l10n.soy;
      case 'treeNuts': return l10n.treeNuts;
      case 'gluten': return l10n.gluten;
      case 'wheat': return l10n.wheat;
      case 'celiacGluten': return l10n.celiacGluten;
      case 'milkAllergy': return l10n.milkAllergy;
      case 'eggAllergy': return l10n.eggAllergy;
      case 'fish': return l10n.fish;
      case 'sesame': return l10n.sesame;
      case 'mustard': return l10n.mustard;
      case 'celery': return l10n.celery;
      case 'lupin': return l10n.lupin;
      case 'sulfites': return l10n.sulfites;
      case 'dustMites': return l10n.dustMites;
      case 'pollen': return l10n.pollen;
      case 'animalDander': return l10n.animalDander;
      case 'mold': return l10n.mold;
      case 'other': return l10n.other;
      default: return allergy['name'] as String;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedList = PreferencesService.selectedAllergies;
    final count = selectedList.length + 1; // allergies + 1 add button

    return Padding(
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
                      l10n.allergyProfile,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D), // green-900
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'تفضيلاتك الغذائية الحالية لتنبيهات السلامة',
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
              const SizedBox(width: 8),
              InkWell(
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) =>
                            const AllergySelectionPage(isEditing: true),
                    ),
                  );
                  setState(() {}); // Refresh after editing
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7), // green-100
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    l10n.edit,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF16A34A), // green-700
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: count,
            itemBuilder: (context, index) {
              if (index < selectedList.length) {
                final allergyName = selectedList[index];
                
                final allergyMeta = PreferencesService.allergyData.firstWhere(
                  (a) => a['name'] == allergyName,
                  orElse: () => {'name': allergyName, 'labelKey': 'other', 'emoji': '❓', 'bgColor': 0xFFF3F4F6},
                );
                
                final label = _getAllergyLabel(context, allergyMeta);
                final emoji = allergyMeta['emoji'] as String;
                final softBgColor = Color(allergyMeta['bgColor'] as int);
                final textColor = isDark ? Colors.white : const Color(0xFF111813);

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const AllergySelectionPage(isEditing: true),
                          ),
                        );
                        setState(() {}); // Refresh after editing
                      },
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1B2B20) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFF16A34A),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: isDark ? softBgColor.withValues(alpha: 0.15) : softBgColor,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                emoji,
                                style: const TextStyle(fontSize: 18),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                label,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: -5,
                      left: -5,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Color(0xFF16A34A),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return GestureDetector(
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const AllergySelectionPage(isEditing: true),
                      ),
                    );
                    setState(() {}); // Refresh after editing
                  },
                  child: CustomPaint(
                    painter: DashedBorderPainter(
                      color: const Color(0x809CA3AF),
                      radius: 16,
                      dashWidth: 4,
                      dashGap: 4,
                    ),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.transparent : const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.add, size: 16, color: Color(0xFF9CA3AF)),
                          const SizedBox(width: 8),
                          Text(
                            l10n.add,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
