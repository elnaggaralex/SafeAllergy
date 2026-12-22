import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:safe_allergy/features/allergy/presentation/pages/allergy_selection_page.dart';
import 'package:safe_allergy/features/auth/presentation/pages/auth_page.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/preferences_service.dart';

import '../widgets/onboarding_content.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finish() {
    PreferencesService.hasSeenOnboarding = true;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AllergySelectionPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF172821)
        : const Color(0xFFF8F7F1);
    final foreground = isDark
        ? const Color(0xFFF8F7F1)
        : const Color(0xFF182E24);
    final secondary = isDark
        ? const Color(0xFFC1D0C5)
        : const Color(0xFF4D6056);
    final accent = isDark ? const Color(0xFFBCE5BF) : const Color(0xFF21553F);
    final buttonText = isDark ? const Color(0xFF172821) : Colors.white;
    final canSignIn = FirebaseAuth.instance.currentUser == null;
    final pages = [
      (l10n.onboardingProfileTitle, l10n.onboardingProfileDescription),
      (l10n.onboardingScanTitle, l10n.onboardingScanDescription),
      (l10n.onboardingDirectoryTitle, l10n.onboardingDirectoryDescription),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 16, 8),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.shield_outlined,
                            size: 21,
                            color: buttonText,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'SafeAllergy',
                            textDirection: TextDirection.ltr,
                            textAlign:
                                Directionality.of(context) == TextDirection.rtl
                                ? TextAlign.right
                                : TextAlign.left,
                            style: TextStyle(
                              color: foreground,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: _finish,
                          style: TextButton.styleFrom(
                            foregroundColor: secondary,
                            minimumSize: const Size(48, 48),
                          ),
                          child: Text(l10n.skip),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: pages.length,
                      itemBuilder: (context, index) {
                        final (title, description) = pages[index];
                        final isLast = index == pages.length - 1;
                        return OnboardingContent(
                          index: index,
                          count: pages.length,
                          title: title,
                          description: description,
                          foreground: foreground,
                          secondary: secondary,
                          accent: accent,
                          buttonText: buttonText,
                          actionLabel: isLast ? l10n.getStarted : l10n.next,
                          onContinue: isLast
                              ? _finish
                              : () {
                                  if (MediaQuery.disableAnimationsOf(context)) {
                                    _pageController.jumpToPage(index + 1);
                                    return;
                                  }
                                  _pageController.animateToPage(
                                    index + 1,
                                    duration: const Duration(milliseconds: 320),
                                    curve: Curves.easeOutCubic,
                                  );
                                },
                          onSignIn: canSignIn
                              ? () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const AuthPage(),
                                  ),
                                )
                              : null,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
