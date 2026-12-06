import 'package:aurakart/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final isLast = controller.currentPageIndex.value == 2;
      return ElevatedButton(
        onPressed: () => controller.nextPage(),
        style: ElevatedButton.styleFrom(
          backgroundColor: dark ? AColors.primaryDark : AColors.buttonPrimary,
          foregroundColor: AColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ASizes.buttonRadius),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(isLast ? 'Get Started' : 'Next'),
            const SizedBox(width: 8),
            const Icon(Iconsax.arrow_right_3, size: 18),
          ],
        ),
      );
    });
  }
}
