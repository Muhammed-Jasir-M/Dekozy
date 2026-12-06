import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/custom_shapes/container/rounded_container.dart';
import 'package:aurakart/common/widgets/products/cart/coupon_widget.dart';
import 'package:aurakart/features/shop/controllers/product/cart_controller.dart';
import 'package:aurakart/features/shop/controllers/product/checkout_controller.dart';
import 'package:aurakart/features/shop/controllers/product/order_controller.dart';
import 'package:aurakart/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:aurakart/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:aurakart/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:aurakart/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:aurakart/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);
    final cartController = CartController.instance;
    final orderController = Get.put(OrderController());
    final checkoutController = Get.put(CheckoutController());

    return Scaffold(
      appBar: AAppBar(
        showBackArrow: true,
        title: Text(
          'Checkout',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            ASizes.defaultSpace,
            ASizes.sm,
            ASizes.defaultSpace,
            110,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 1. Delivery Address Card
              ARoundedContainer(
                showBorder: true,
                borderColor:
                    darkMode ? AColors.borderDark : AColors.borderPrimary,
                padding: const EdgeInsets.all(ASizes.md),
                backgroundColor:
                    darkMode ? AColors.darkContainer : AColors.white,
                child: const ABillingAddressSection(),
              ),
              const SizedBox(height: 14),

              /// 2. Items & Promo Code
              ARoundedContainer(
                showBorder: true,
                borderColor:
                    darkMode ? AColors.borderDark : AColors.borderPrimary,
                padding: const EdgeInsets.all(ASizes.md),
                backgroundColor:
                    darkMode ? AColors.darkContainer : AColors.white,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ACartItems(showAddRemoveButtons: false),
                    SizedBox(height: 14),
                    ACouponCode(),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              /// 3. Payment Method Card
              ARoundedContainer(
                showBorder: true,
                borderColor:
                    darkMode ? AColors.borderDark : AColors.borderPrimary,
                padding: const EdgeInsets.all(ASizes.md),
                backgroundColor:
                    darkMode ? AColors.darkContainer : AColors.white,
                child: const ABillingPaymentSection(),
              ),
              const SizedBox(height: 14),

              /// 4. Price Breakdown Card
              ARoundedContainer(
                showBorder: true,
                borderColor:
                    darkMode ? AColors.borderDark : AColors.borderPrimary,
                padding: const EdgeInsets.all(ASizes.md),
                backgroundColor:
                    darkMode ? AColors.darkContainer : AColors.white,
                child: const ABillingAmountSection(),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(() {
        final subTotal = cartController.totalCartPrice.value;
        if (subTotal <= 0) return const SizedBox.shrink();

        final totalAmount =
            APricingCalculator.calculateTotalPrice(subTotal, 'IN');
        final shippingCost =
            APricingCalculator.calculateShippingCost(subTotal, 'IN');
        final taxCost = APricingCalculator.calculateTax(subTotal, 'IN');

        return Container(
          padding: const EdgeInsets.fromLTRB(
            ASizes.defaultSpace,
            12,
            ASizes.defaultSpace,
            16,
          ),
          decoration: BoxDecoration(
            color: darkMode ? AColors.dark : AColors.white,
            border: Border(
              top: BorderSide(
                color: darkMode ? AColors.borderDark : AColors.borderPrimary,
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
                      'Total',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Text(
                      '\u{20B9}${totalAmount.toStringAsFixed(0)}',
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
                    onPressed: () {
                      final selectedPaymentMethod =
                          checkoutController.selectedPaymentMethod.value.name;
                      orderController.processOrder(
                        selectedPaymentMethod,
                        totalAmount,
                        shippingCost,
                        taxCost,
                      );
                    },
                    child: const Text('Place Order'),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
