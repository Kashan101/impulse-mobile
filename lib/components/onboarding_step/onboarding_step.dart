import 'package:flutter/material.dart';

import '../app_text_style/app_text_style.dart';

class OnboardingStep extends StatelessWidget {
  final String text;
  final String? imagePath;

  const OnboardingStep({
    Key? key,
    required this.text,
    this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.body(context),
        ),
        const SizedBox(height: 20),
        if (imagePath != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath!,
              width: MediaQuery.sizeOf(context).width * 0.8,
              fit: BoxFit.contain,
            ),
          ),
      ],
    );
  }
}
