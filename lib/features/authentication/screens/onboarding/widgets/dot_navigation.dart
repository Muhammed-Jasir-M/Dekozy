import 'package:aurakart/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final darkMode = Theme.of(context).brightness == Brightness.dark;

    return SmoothPageIndicator(
      controller: controller.pageController,
      onDotClicked: controller.dotNavigationClick,
      count: 3,
      effect: ExpandingDotsEffect(
        activeDotColor: darkMode ? AColors.primaryDark : AColors.primary,
        dotColor: darkMode ? AColors.borderDark : AColors.borderPrimary,
        dotHeight: 7,
        dotWidth: 10,
        expansionFactor: 3,
        spacing: 6,
      ),
    );
  }
}
