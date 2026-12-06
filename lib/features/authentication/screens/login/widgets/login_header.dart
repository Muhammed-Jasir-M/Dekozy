import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/constants/text_strings.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class ALoginHeader extends StatelessWidget {
  const ALoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Image(
          height: 84,
          fit: BoxFit.contain,
          image: AssetImage(
            darkMode ? AImages.lightAppLogo : AImages.darkAppLogo,
          ),
        ),
        const SizedBox(height: ASizes.spaceBtwSections),
        Text(
          ATexts.loginTitle,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 8),
        Text(
          ATexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: darkMode ? AColors.textMutedDark : AColors.textSecondary,
              ),
        ),
      ],
    );
  }
}
