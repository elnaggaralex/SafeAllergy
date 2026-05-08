import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF13EC5B);
    final Color darkGreen = const Color(0xFF102216);
    final Color lightGreen = const Color(0xFFD4E7D6);
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'شروط الاستخدام',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            // Logo & Header
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'اتفاقيّة الاستخدام القانونيّة',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Card 1: Introduction
            _buildStandardCard(
              title: '1. مقدمة',
              content: 'مرحباً بكم في SafeAllergy. إن استخدامكم لهذا التطبيق يعني موافقتكم الكاملة على الشروط والأحكام الواردة هنا. تم تصميم هذا النظام ليكون ملاذاً آمناً لمجتمع مرضى الحساسية، وتوفير الأدوات اللازمة للتحقق من سلامة الأطعمة بكل دقة وشفافية.',
              icon: Icons.info_outline,
              iconColor: primaryColor,
            ),
            const SizedBox(height: 16),

            // Card 2: User Responsibilities (Light Green)
            _buildStatusCard(
              title: '2. مسؤوليات المستخدم',
              content: 'يجب على المستخدم تقديم معلومات دقيقة حول حالات الحساسية الخاصة به لضمان دقة نتائج المسح الضوئي.',
              bgColor: lightGreen.withValues(alpha: 0.5),
              icon: Icons.check_circle_outline,
              items: [
                'تحديث الملف الطبي دورياً',
                'عدم مشاركة الحساب الشخصي',
              ],
            ),
            const SizedBox(height: 16),

            // Card 3: Digital Security
            _buildStandardCard(
              title: 'الأمان الرقمي',
              content: 'نحن نلتزم بحماية بياناتكم الحيوية باستخدام أعلى معايير التشفير، ولكن يظل المستخدم مسؤولاً عن الحفاظ على سرية كلمة المرور.',
              icon: Icons.shield_outlined,
              iconColor: Colors.orangeAccent,
            ),
            const SizedBox(height: 16),

            // Card 4: Disclaimer (Dark Green)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: darkGreen,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      const Text(
                        '3. إخلاء المسؤولية',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'رغم دقة تقنيات الذكاء الاصطناعي لدينا، فإن المعلومات المقدمة عبر SafeAllergy هي لأغراض إرشادية فقط. لا يجب اعتبارها بديلاً عن الاستشارة الطبية المتخصصة أو قراءة ملصق المنتج الفعلي. نحن لا نتحمل مسؤولية أي رد فعل تحسسي ناتج عن أخطاء في البيانات المصدرية من الشركات المصنعة.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'SAFE FOOD VERIFIED',
                      style: TextStyle(
                        color: Color(0xFF102216),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Card 5: Changes to Terms
            _buildStandardCard(
              title: '4. التغييرات في الشروط',
              content: 'نحتفظ بالحق في تحديث هذه الشروط في أي وقت. سيتم إخطار المستخدمين بأي تغييرات جوهرية عبر إشعارات التطبيق. استمرارك في استخدام التطبيق بعد التحديث يعتبر قبولاً ضمنياً للشروط الجديدة.',
              icon: Icons.update,
              iconColor: primaryColor,
            ),
            const SizedBox(height: 40),

            // Agree Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: darkGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'لقد قرأت وأوافق على جميع الشروط',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildStandardCard({
    required String title,
    required String content,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Icon(icon, color: iconColor, size: 28),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF4B5563),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard({
    required String title,
    required String content,
    required Color bgColor,
    required IconData icon,
    required List<String> items,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF065F46),
                ),
              ),
              Icon(icon, color: const Color(0xFF065F46), size: 28),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF065F46),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                const Icon(Icons.check_circle, size: 18, color: Color(0xFF065F46)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF065F46),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
