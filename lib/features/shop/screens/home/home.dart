import 'package:aurakart/common/widgets/layouts/grid_layout.dart';
import 'package:aurakart/common/widgets/products/product-cards/product_card_horizontal.dart';
import 'package:aurakart/common/widgets/products/product-cards/product_card_vertical.dart';
import 'package:aurakart/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aurakart/common/widgets/texts/section_heading.dart';
import 'package:aurakart/features/personalization/controllers/address_controller.dart';
import 'package:aurakart/features/personalization/screens/address/address.dart';
import 'package:aurakart/features/shop/controllers/product/product_controller.dart';
import 'package:aurakart/features/shop/screens/all_products/all_products.dart';
import 'package:aurakart/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:aurakart/features/shop/screens/home/widgets/home_categories.dart';
import 'package:aurakart/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:aurakart/features/shop/screens/search/search.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    final addressController = Get.put(AddressController());
    final dark = Theme.of(context).brightness == Brightness.dark;
    final surface = dark ? AColors.darkContainer : AColors.lightContainer;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;
    final accent = dark ? AColors.primaryDark : AColors.primary;
    final muted = dark ? AColors.darkGrey : AColors.textSecondary;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Compact Gallery Top Bar
            const AHomeAppbar(),

            /// Inline Search Bar + Delivery Location Strip
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => Get.to(
                      () => const SearchScreen(),
                      transition: Transition.fadeIn,
                      duration: const Duration(milliseconds: 180),
                    ),
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: border),
                      ),
                      child: Row(
                        children: [
                          Icon(Iconsax.search_normal_1, size: 18, color: muted),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Search sofas, lamps, decor...',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: muted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => Get.to(() => const UserAddressScreen()),
                    child: Obx(() {
                      final addr = addressController.selectedAddress.value;
                      final hasAddr = addr.id.isNotEmpty;
                      final label = hasAddr
                          ? 'Deliver to ${addr.name.split(' ').first} • ${addr.city} ${addr.postalCode}'
                          : 'Add delivery address';
                      return Row(
                        children: [
                          Icon(Iconsax.location, size: 15, color: accent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: dark
                                        ? AColors.white
                                        : AColors.textPrimary,
                                  ),
                            ),
                          ),
                          Icon(Iconsax.arrow_right_3, size: 14, color: muted),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            /// Editorial Promo Carousel Right at Fold
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
              child: APromoSlider(),
            ),
            const SizedBox(height: 14),

            /// 3-Column Trust Promise Strip
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: border),
                ),
                child: Row(
                  children: [
                    _TrustItem(
                      icon: Iconsax.refresh_left_square,
                      label: '7-Day Returns',
                      accent: accent,
                    ),
                    _TrustDivider(color: border),
                    _TrustItem(
                      icon: Iconsax.money_recive,
                      label: 'Cash on Delivery',
                      accent: accent,
                    ),
                    _TrustDivider(color: border),
                    _TrustItem(
                      icon: Iconsax.verify,
                      label: 'Verified Quality',
                      accent: accent,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            /// Category Pill Strip
            const AHomeCategories(),
            const SizedBox(height: 24),

            /// New Arrivals Horizontal Rail
            Obx(() {
              if (controller.featuredProducts.isEmpty) {
                return const SizedBox.shrink();
              }
              final railCount = controller.featuredProducts.length > 5
                  ? 5
                  : controller.featuredProducts.length;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: ASizes.defaultSpace),
                    child: ASectionHeading(
                      title: 'New Arrivals',
                      onPressed: () => Get.to(
                        () => AllProducts(
                          title: 'New Arrivals',
                          futureMethod: controller.fetchAllFeaturedProducts(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 128,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                          horizontal: ASizes.defaultSpace),
                      scrollDirection: Axis.horizontal,
                      itemCount: railCount,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, index) => AProductHorizontal(
                        product: controller.featuredProducts[index],
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                ],
              );
            }),

            /// Curated Pieces 2-Column Gallery Grid
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ASectionHeading(
                    title: ATexts.popularProducts,
                    onPressed: () => Get.to(
                      () => AllProducts(
                        title: ATexts.popularProducts,
                        futureMethod: controller.fetchAllFeaturedProducts(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Obx(
                    () {
                      if (controller.isLoading.value) {
                        return const AVerticalProductShimmer();
                      }

                      if (controller.featuredProducts.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 32),
                          child: Center(
                            child: Text(
                              'No products available right now.',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        );
                      }

                      return AGridLayout(
                        itemCount: controller.featuredProducts.length,
                        itemBuilder: (_, index) => AProductCardVertical(
                          product: controller.featuredProducts[index],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 88),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  const _TrustItem({
    required this.icon,
    required this.label,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 15, color: accent),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustDivider extends StatelessWidget {
  const _TrustDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 16,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: color,
    );
  }
}
