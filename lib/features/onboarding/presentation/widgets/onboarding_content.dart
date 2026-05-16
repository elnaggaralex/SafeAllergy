import 'package:flutter/material.dart';
import 'package:safe_allergy/core/presentation/widgets/fade_in_slide.dart';

class OnboardingContent extends StatelessWidget {
  final String title;
  final String description;
  final Widget widget;
  final Color textColor;
  final Color subTextColor;

  const OnboardingContent({
    super.key,
    required this.title,
    required this.description,
    required this.widget,
    required this.textColor,
    required this.subTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: FadeInSlide(
            duration: const Duration(milliseconds: 800),
            offset: const Offset(0, 0.1),
            child: Align(
              alignment: Alignment.center,
              child: widget,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              FadeInSlide(
                duration: const Duration(milliseconds: 600),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FadeInSlide(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 200),
                child: Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: subTextColor,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
