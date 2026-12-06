import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/features/authentication/controllers/forget_password/forget_password_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/constants/text_strings.dart';
import 'package:aurakart/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: const AAppBar(showBackArrow: true),
      body: Padding(
        padding: const EdgeInsets.all(ASizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ATexts.forgetPasswordTitle,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              ATexts.forgetPasswordSubtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: dark ? AColors.textMutedDark : AColors.textSecondary,
                  ),
            ),
            const SizedBox(height: ASizes.spaceBtwSections),
            Form(
              key: controller.forgetPasswordFormKey,
              child: AutofillGroup(
                child: TextFormField(
                  controller: controller.email,
                  validator: AValidator.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.sms),
                    labelText: ATexts.email,
                  ),
                ),
              ),
            ),
            const SizedBox(height: ASizes.spaceBtwSections),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.sendPasswordResetEmail(),
                child: const Text(ATexts.submit),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
