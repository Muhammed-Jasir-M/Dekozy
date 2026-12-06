import 'package:aurakart/features/shop/controllers/product/cart_controller.dart';
import 'package:aurakart/features/shop/controllers/product/product_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ABottomAddToCart extends StatelessWidget {
  const ABottomAddToCart({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);
    final controller = CartController.instance;
    final productController = ProductController.instance;
    controller.updateAlreadyAddedProductCount(product);

    final bg = darkMode ? AColors.dark : AColors.white;
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        ASizes.defaultSpace,
        12,
        ASizes.defaultSpace,
        16,
      ),
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: border)),
      ),
      child: SafeArea(
        top: false,
        child: Obx(
          () => Row(
            children: [
              /// Live Price Column
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  Text(
                    '\u{20B9}${productController.getProductPrice(product)}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                  ),
                ],
              ),

              const SizedBox(width: 14),

              /// Compact Stepper
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 36),
                      onPressed: () =>
                          controller.productQuantityInCart.value < 1
                              ? null
                              : controller.productQuantityInCart.value -= 1,
                      icon: const Icon(Iconsax.minus, size: 16),
                    ),
                    Text(
                      controller.productQuantityInCart.value.toString(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 36),
                      onPressed: () =>
                          controller.productQuantityInCart.value += 1,
                      icon: const Icon(Iconsax.add, size: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              /// Klein Blue Add to Bag CTA
              Expanded(
                child: ElevatedButton(
                  onPressed: controller.productQuantityInCart.value < 1
                      ? null
                      : () => controller.addToCart(product),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    side: BorderSide(color: accent),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Add to Bag'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
