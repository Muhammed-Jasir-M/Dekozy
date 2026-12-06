import 'package:aurakart/common/widgets/images/rounded_image.dart';
import 'package:aurakart/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:aurakart/common/widgets/texts/product_price_text.dart';
import 'package:aurakart/features/shop/controllers/product/cart_controller.dart';
import 'package:aurakart/features/shop/controllers/product/product_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/features/shop/screens/product_details/product_details.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/enums.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Gallery-style borderless product card with full-width Add to Bag pill.
class AProductCardVertical extends StatelessWidget {
  const AProductCardVertical({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final cartController = CartController.instance;
    final salePercentage =
        controller.calculateSalePercentage(product.price, product.salePrice);
    final darkMode = AHelperFunctions.isDarkMode(context);

    final imgBg = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;
    final muted = darkMode ? AColors.textMutedDark : AColors.textSecondary;
    final isVariable = product.productType != ProductType.single.toString();

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product: product)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Borderless 4:5 Image Frame
          Container(
            height: 162,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: imgBg,
              borderRadius: BorderRadius.circular(ASizes.cardRadiusLg),
            ),
            child: Stack(
              children: [
                Center(
                  child: ARoundedImage(
                    imageUrl: product.thumbnail,
                    applyImageRadius: true,
                    isNetworkImage: true,
                    backgroundColor: Colors.transparent,
                  ),
                ),
                if (salePercentage != null)
                  Positioned(
                    top: 2,
                    left: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '-$salePercentage%',
                        style: const TextStyle(
                          color: AColors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: -2,
                  right: -2,
                  child: AFavouriteIcon(productId: product.id),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          /// Uppercase Brand Label
          if (product.brand != null)
            Text(
              product.brand!.name.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
                color: muted,
              ),
            ),

          const SizedBox(height: 2),

          /// Product Title
          Text(
            product.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
          ),

          const SizedBox(height: 4),

          /// Price Row
          Row(
            children: [
              AProductPriceText(price: controller.getProductPrice(product)),
              if (product.productType == ProductType.single.toString() &&
                  product.salePrice > 0) ...[
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '\u{20B9}${product.price.toString()}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          decoration: TextDecoration.lineThrough,
                        ),
                  ),
                ),
              ],
            ],
          ),

          const Spacer(),

          /// Full-Width Pill Action (replaces old bottom-right + square)
          Obx(() {
            final qty = cartController.getProductQuantityInCart(product.id);
            final inBag = qty > 0;
            return GestureDetector(
              onTap: () {
                if (isVariable) {
                  Get.to(() => ProductDetailScreen(product: product));
                } else {
                  final item = cartController.convertToCartItem(product, 1);
                  cartController.addOneToCart(item);
                }
              },
              child: Container(
                width: double.infinity,
                height: 36,
                decoration: BoxDecoration(
                  color: inBag ? accent : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: inBag ? accent : border),
                ),
                child: Center(
                  child: Text(
                    inBag
                        ? 'In Bag ($qty)'
                        : (isVariable ? 'Select Option' : 'Add to Bag'),
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: inBag
                          ? AColors.white
                          : (darkMode
                              ? AColors.textWhite
                              : AColors.textPrimary),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
