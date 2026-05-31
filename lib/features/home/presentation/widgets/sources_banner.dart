import 'package:flutter/material.dart';

class SourcesBanner extends StatelessWidget {
  const SourcesBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0x3322C55E), // green border
          width: 1,
        ),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0FDF4), Color(0xFFDCFCE7)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'مصادرنا الغذائية',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF14532D), // green-900
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'بياناتنا مدعومة بـ OpenFoodFacts والمصادر المحلية',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6B7280), // gray-500
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              // Action when clicking the view sources button
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text(
                    'مصادر البيانات',
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                  content: const Text(
                    'يعتمد تطبيق حساسية آمنة على قاعدة البيانات المفتوحة للأغذية OpenFoodFacts بالإضافة إلى قاعدة بيانات محلية مخصصة للمنتجات والمتاجر في جمهورية مصر العربية لضمان دقة معلومات الحساسية.',
                    style: TextStyle(fontFamily: 'Cairo'),
                    textAlign: TextAlign.right,
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text(
                        'إغلاق',
                        style: TextStyle(fontFamily: 'Cairo', color: Color(0xFF16A34A)),
                      ),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Text(
                'عرض',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF16A34A),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
