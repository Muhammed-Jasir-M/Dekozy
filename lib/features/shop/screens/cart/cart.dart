import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/features/shop/controllers/product/cart_controller.dart';
import 'package:aurakart/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:aurakart/features/shop/screens/checkout/checkout.dart';
import 'package:aurakart/navigation_menu.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/loaders/animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AAppBar(
        showBackArrow: true,
        title: Obx(() {
          final count = controller.noOfCartItems.value;
          return Row(
            children: [
              Text('Bag', style: Theme.of(context).textTheme.headlineSmall),
              if (count > 0) ...[
                const SizedBox(width: 8),
                Text(
                  '($count)',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: dark ? AColors.darkGrey : AColors.textSecondary,
                      ),
                ),
              ],
            ],
          );
        }),
      ),
      body: Obx(
        () {
          final emptyWidget = AAnimationLoaderWidget(
            text: 'Your bag is empty',
            animation: AImages.cartAnimation,
            showAction: true,
            actionText: 'Browse pieces',
            onActionPressed: () => Get.off(() => const NavigationMenu()),
          );

          if (controller.cartItems.isEmpty) {
            return emptyWidget;
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              ASizes.defaultSpace,
              ASizes.sm,
              ASizes.defaultSpace,
              110,
            ),
            children: const [
              ACartItems(),
            ],
          );
        },
      ),
      bottomNavigationBar: Obx(
        () => controller.cartItems.isEmpty
            ? const SizedBox.shrink()
            : Container(
                padding: const EdgeInsets.fromLTRB(
                  ASizes.defaultSpace,
                  12,
                  ASizes.defaultSpace,
                  16,
                ),
                decoration: BoxDecoration(
                  color: dark ? AColors.dark : AColors.white,
                  border: Border(
                    top: BorderSide(
                      color:
                          dark ? AColors.borderDark : AColors.borderPrimary,
                    ),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Subtotal',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Text(
                            '\u{20B9}${controller.totalCartPrice.value.toStringAsFixed(0)}',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () =>
                              Get.to(() => const CheckoutScreen()),
                          child: const Text('Checkout'),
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
