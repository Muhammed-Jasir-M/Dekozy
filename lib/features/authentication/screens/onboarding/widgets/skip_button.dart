import 'package:aurakart/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;

    return TextButton(
      onPressed: () => OnBoardingController.instance.skipPage(),
      style: TextButton.styleFrom(
        foregroundColor:
            darkMode ? AColors.textMutedDark : AColors.textSecondary,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      child: const Text('Skip'),
    );
  }
}
