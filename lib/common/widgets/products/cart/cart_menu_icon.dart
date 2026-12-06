import 'package:aurakart/features/shop/controllers/product/cart_controller.dart';
import 'package:aurakart/features/shop/screens/cart/cart.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ACartCouterIcon extends StatelessWidget {
  const ACartCouterIcon({
    super.key,
    this.iconColor,
    this.counterBgColor,
    this.counterTextColor,
  });

  final Color? iconColor;
  final Color? counterBgColor, counterTextColor;

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);
    final controller = Get.find<CartController>();
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final fg = iconColor ?? (darkMode ? AColors.textWhite : AColors.textPrimary);
    final badgeBg =
        counterBgColor ?? (darkMode ? AColors.primaryDark : AColors.primary);

    return GestureDetector(
      onTap: () => Get.to(() => const CartScreen()),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: darkMode ? AColors.borderDark : AColors.borderPrimary,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Iconsax.shopping_bag, size: 18, color: fg),
            const SizedBox(width: 6),
            Obx(
              () => Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: controller.noOfCartItems.value > 0
                      ? badgeBg
                      : (darkMode ? AColors.borderDark : AColors.borderPrimary),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  controller.noOfCartItems.value.toString(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: controller.noOfCartItems.value > 0
                        ? (counterTextColor ?? AColors.white)
                        : (darkMode ? AColors.textMutedDark : AColors.textSecondary),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
