import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';

import 'onboarding_illustration.dart';

class OnboardingContent extends StatelessWidget {
  const OnboardingContent({
    super.key,
    required this.index,
    required this.count,
    required this.title,
    required this.description,
    required this.foreground,
    required this.secondary,
    required this.accent,
    required this.buttonText,
    required this.actionLabel,
    required this.onContinue,
    required this.onSignIn,
  });

  final int index;
  final int count;
  final String title;
  final String description;
  final Color foreground;
  final Color secondary;
  final Color accent;
  final Color buttonText;
  final String actionLabel;
  final VoidCallback onContinue;
  final VoidCallback? onSignIn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final step = MaterialLocalizations.of(
      context,
    ).tabLabel(tabIndex: index + 1, tabCount: count);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final artHeight = (constraints.maxHeight * .52).clamp(174.0, 376.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: artHeight,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: CustomPaint(
                          painter: OnboardingIllustration(index: index),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Semantics(
                      label: step,
                      child: ExcludeSemantics(
                        child: Row(
                          children: List.generate(count, (segment) {
                            return Container(
                              margin: const EdgeInsetsDirectional.only(end: 5),
                              width: segment == index ? 28 : 12,
                              height: 4,
                              decoration: BoxDecoration(
                                color: segment == index
                                    ? accent
                                    : isDark
                                    ? const Color(0xFF4A6255)
                                    : const Color(0xFFD0DAD0),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: TextStyle(
                          color: foreground,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          height: 1.24,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        color: secondary,
                        fontSize: 16,
                        height: 1.55,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 22, bottom: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FilledButton(
                        onPressed: onContinue,
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: buttonText,
                          minimumSize: const Size(0, 56),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          textStyle: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        child: Row(
                          children: [
                            Expanded(child: Text(actionLabel)),
                            const SizedBox(width: 12),
                            const Icon(Icons.arrow_forward_rounded, size: 22),
                          ],
                        ),
                      ),
                      if (onSignIn != null) ...[
                        const SizedBox(height: 4),
                        TextButton(
                          onPressed: onSignIn,
                          style: TextButton.styleFrom(
                            foregroundColor: accent,
                            minimumSize: const Size(0, 48),
                          ),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '${l10n.alreadyHaveAccount} ',
                                  style: TextStyle(color: secondary),
                                ),
                                TextSpan(
                                  text: l10n.logInText,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
