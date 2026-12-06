import 'package:aurakart/common/widgets/images/circular_image.dart';
import 'package:aurakart/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:aurakart/common/widgets/texts/product_price_text.dart';
import 'package:aurakart/features/shop/controllers/product/product_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/enums.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class AProductMetaData extends StatelessWidget {
  const AProductMetaData({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final salePercentage =
        controller.calculateSalePercentage(product.price, product.salePrice);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AColors.primaryDark : AColors.primary;
    final stockStatus = controller.getProductStockStatus(product.stock);
    final inStock = product.stock > 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Brand + Stock Pill
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (product.brand != null)
              Row(
                children: [
                  ACircularImage(
                    image: product.brand!.image,
                    width: 28,
                    height: 28,
                    padding: 2,
                    backgroundColor:
                        dark ? AColors.darkContainer : AColors.lightContainer,
                    isNetworkImage: true,
                  ),
                  const SizedBox(width: 8),
                  ABrandTitleWithVerifiedIcon(
                    title: product.brand!.name,
                    brandTextSize: TextSizes.medium,
                  ),
                ],
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: (inStock ? AColors.success : AColors.error)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                stockStatus,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: inStock ? AColors.success : AColors.error,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        /// Product Title
        Text(
          product.title,
          style: Theme.of(context).textTheme.headlineMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        const SizedBox(height: 12),

        /// Price Row
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AProductPriceText(
              price: controller.getProductPrice(product),
              isLarge: true,
            ),
            if (product.productType == ProductType.single.toString() &&
                product.salePrice > 0) ...[
              const SizedBox(width: 10),
              Text(
                '\u{20B9}${product.price}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color:
                          dark ? AColors.textMutedDark : AColors.textSecondary,
                      decoration: TextDecoration.lineThrough,
                    ),
              ),
            ],
            if (salePercentage != null) ...[
              const SizedBox(width: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '-$salePercentage%',
                  style: const TextStyle(
                    color: AColors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
