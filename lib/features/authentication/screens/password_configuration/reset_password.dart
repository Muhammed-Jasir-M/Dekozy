import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/features/authentication/controllers/forget_password/forget_password_controller.dart';
import 'package:aurakart/features/authentication/screens/login/login.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/constants/text_strings.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);
    final accent = dark ? AColors.primaryDark : AColors.primary;

    return SafeArea(
      child: Scaffold(
        appBar: AAppBar(
          showBackArrow: false,
          actions: [
            IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(CupertinoIcons.clear),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(ASizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  decoration: BoxDecoration(
                    color: dark ? AColors.darkContainer : AColors.lightContainer,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: dark ? AColors.borderDark : AColors.borderPrimary,
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(Iconsax.key, size: 34, color: accent),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'RESET LINK SENT',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ASizes.spaceBtwSections),
                Text(
                  ATexts.changeYourPasswordTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                if (email.isNotEmpty) ...[
                  Text(
                    email,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: accent,
                        ),
                  ),
                  const SizedBox(height: 8),
                ],
                Text(
                  ATexts.changeYourPasswordSubTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: dark
                            ? AColors.textMutedDark
                            : AColors.textSecondary,
                      ),
                ),
                const SizedBox(height: ASizes.spaceBtwSections),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.offAll(() => const LoginScreen()),
                    child: const Text(ATexts.done),
                  ),
                ),
                const SizedBox(height: ASizes.spaceBtwItems),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => ForgetPasswordController.instance
                        .resendPasswordResetEmail(email),
                    child: const Text(ATexts.resendEmail),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
