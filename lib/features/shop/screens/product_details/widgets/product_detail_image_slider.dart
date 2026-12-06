import 'package:aurakart/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:aurakart/features/shop/controllers/product/images_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/features/shop/screens/ar_product/ar_product.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

/// Swipeable PageView gallery with floating counter pill & 3D trigger.
class AProductImageSlider extends StatefulWidget {
  const AProductImageSlider({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  State<AProductImageSlider> createState() => _AProductImageSliderState();
}

class _AProductImageSliderState extends State<AProductImageSlider> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);
    final controller = Get.put(ImagesController());
    final images = controller.getAllProductImages(widget.product);
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;
    final pillBg = darkMode ? AColors.dark : AColors.white;

    return Container(
      height: 390,
      width: double.infinity,
      color: surface,
      child: Stack(
        children: [
          /// Swipeable Full-Bleed PageView
          PageView.builder(
            controller: _pageController,
            itemCount: images.isEmpty ? 1 : images.length,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
              if (images.isNotEmpty) {
                controller.selectedProductImage.value = images[index];
              }
            },
            itemBuilder: (_, index) {
              final img = images.isEmpty ? widget.product.thumbnail : images[index];
              return GestureDetector(
                onTap: () => controller.showEnlargedImage(img),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 76, 28, 44),
                  child: CachedNetworkImage(
                    imageUrl: img,
                    fit: BoxFit.contain,
                    progressIndicatorBuilder: (_, __, downloadProgress) =>
                        Center(
                      child: CircularProgressIndicator(
                        value: downloadProgress.progress,
                        color: accent,
                      ),
                    ),
                    errorWidget: (_, __, ___) =>
                        const Icon(Icons.image_not_supported),
                  ),
                ),
              );
            },
          ),

          /// Top Floating Controls (Back + Saved)
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: ASizes.defaultSpace, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: pillBg,
                        shape: BoxShape.circle,
                        border: Border.all(color: border),
                      ),
                      child: Icon(
                        Iconsax.arrow_left,
                        size: 20,
                        color:
                            darkMode ? AColors.textWhite : AColors.textPrimary,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: pillBg,
                      shape: BoxShape.circle,
                      border: Border.all(color: border),
                    ),
                    child: AFavouriteIcon(productId: widget.product.id),
                  ),
                ],
              ),
            ),
          ),

          /// Bottom-Left Image Counter Pill (e.g. 1 / 4)
          if (images.length > 1)
            Positioned(
              bottom: 14,
              left: ASizes.defaultSpace,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: border),
                ),
                child: Text(
                  '${_currentIndex + 1} / ${images.length}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ),

          /// Bottom-Right 3D / AR Pill
          Positioned(
            bottom: 14,
            right: ASizes.defaultSpace,
            child: GestureDetector(
              onTap: () => Get.to(() => ArProductScreen(product: widget.product)),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: darkMode ? AColors.dark : AColors.buttonPrimary,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.threed_rotation_rounded,
                        color: AColors.white, size: 15),
                    SizedBox(width: 5),
                    Text(
                      'View in 3D',
                      style: TextStyle(
                        color: AColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
