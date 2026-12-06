import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/login_signup/form_divider.dart';
import 'package:aurakart/common/widgets/login_signup/social_buttons.dart';
import 'package:aurakart/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      child: Scaffold(
        appBar: const AAppBar(showBackArrow: true),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(ASizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ATexts.signupTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  'Create a Dekozy profile to save items and track deliveries.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: dark
                            ? AColors.textMutedDark
                            : AColors.textSecondary,
                      ),
                ),
                const SizedBox(height: ASizes.spaceBtwSections),
                const ASignupForm(),
                const SizedBox(height: ASizes.spaceBtwSections),
                const AFormDivider(dividerText: ATexts.orSignUpWith),
                const SizedBox(height: ASizes.spaceBtwItems),
                const ASocialButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
