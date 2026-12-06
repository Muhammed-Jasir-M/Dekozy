import 'package:aurakart/common/widgets/brands/brand_card.dart';
import 'package:aurakart/common/widgets/custom_shapes/container/rounded_container.dart';
import 'package:aurakart/common/widgets/shimmers/shimmer.dart';
import 'package:aurakart/features/shop/models/brand_model.dart';
import 'package:aurakart/features/shop/screens/brand/brand_products.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ABrandShowcase extends StatelessWidget {
  const ABrandShowcase({
    super.key,
    required this.images,
    required this.brand,
    this.productCount,
  });

  final BrandModel brand;
  final List<String> images;
  final int? productCount;

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);

    return InkWell(
      borderRadius: BorderRadius.circular(ASizes.cardRadiusLg),
      onTap: () => Get.to(() => BrandProducts(brand: brand)),
      child: ARoundedContainer(
        showBorder: true,
        borderColor: darkMode ? AColors.borderDark : AColors.borderPrimary,
        backgroundColor: darkMode ? AColors.darkContainer : AColors.white,
        padding: const EdgeInsets.all(ASizes.md),
        margin: const EdgeInsets.only(bottom: ASizes.spaceBtwItems),
        child: Column(
          children: [
            ABrandCard(
              showBorder: false,
              brand: brand,
              productCount: productCount,
            ),
            const SizedBox(height: ASizes.spaceBtwItems),
            Row(
              children: images
                  .map((image) => _brandTopProductImageWidget(image, context))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _brandTopProductImageWidget(String image, BuildContext context) {
  final darkMode = AHelperFunctions.isDarkMode(context);
  return Expanded(
    child: ARoundedContainer(
      height: 92,
      radius: ASizes.cardRadiusSm,
      backgroundColor: darkMode ? AColors.dark : AColors.lightContainer,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(ASizes.sm),
      child: CachedNetworkImage(
        fit: BoxFit.contain,
        imageUrl: image,
        progressIndicatorBuilder: (context, url, downloadprogress) =>
            const AShimmerEffect(width: 90, height: 90),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    ),
  );
}
