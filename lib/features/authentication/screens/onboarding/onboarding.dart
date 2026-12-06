import 'package:aurakart/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:aurakart/features/authentication/screens/onboarding/widgets/dot_navigation.dart';
import 'package:aurakart/features/authentication/screens/onboarding/widgets/next_button.dart';
import 'package:aurakart/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:aurakart/features/authentication/screens/onboarding/widgets/skip_button.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// Top Editorial Bar: Wordmark + Skip
            Padding(
              padding: const EdgeInsets.fromLTRB(
                ASizes.defaultSpace,
                12,
                ASizes.defaultSpace,
                8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: dark ? AColors.primaryDark : AColors.primary,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'DEKOZY',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              letterSpacing: 1.8,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const OnBoardingSkip(),
                ],
              ),
            ),

            /// Swipeable Editorial Pages
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.updatePageIndicator,
                children: const [
                  OnBoardingPage(
                    stepLabel: '01 / 03',
                    image: AImages.onBoardingImage1,
                    title: ATexts.onBoardingTitlel,
                    subTitle: ATexts.onBoardingSubTitle1,
                  ),
                  OnBoardingPage(
                    stepLabel: '02 / 03',
                    image: AImages.onBoardingImage2,
                    title: ATexts.onBoardingTitle2,
                    subTitle: ATexts.onBoardingSubTitle2,
                  ),
                  OnBoardingPage(
                    stepLabel: '03 / 03',
                    image: AImages.onBoardingImage3,
                    title: ATexts.onBoardingTitle3,
                    subTitle: ATexts.onBoardingSubTitle3,
                  ),
                ],
              ),
            ),

            /// Bottom Controls: Segmented Dots + Primary CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(
                ASizes.defaultSpace,
                8,
                ASizes.defaultSpace,
                ASizes.defaultSpace,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  OnBoardingDotNavigation(),
                  OnBoardingNextButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
