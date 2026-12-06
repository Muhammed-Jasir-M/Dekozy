import 'package:aurakart/features/shop/controllers/review/review_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:aurakart/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:aurakart/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:aurakart/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:aurakart/features/shop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:aurakart/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/enums.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final ProductModel product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedTab = 0; // 0 = Overview, 1 = Reviews

  @override
  Widget build(BuildContext context) {
    final reviewController = ReviewController.getOrPut(widget.product);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AColors.primaryDark : AColors.primary;
    final surface = dark ? AColors.darkContainer : AColors.lightContainer;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;

    return Scaffold(
      bottomNavigationBar: ABottomAddToCart(product: widget.product),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AProductImageSlider(product: widget.product),
            Padding(
              padding: const EdgeInsets.all(ASizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AProductMetaData(product: widget.product),
                  const SizedBox(height: 14),
                  ARatingAndShare(product: widget.product),
                  const SizedBox(height: 18),

                  /// 3-Column Service Highlights Strip
                  Row(
                    children: [
                      _HighlightTile(
                        icon: Iconsax.truck_fast,
                        label: 'Fast Dispatch',
                        surface: surface,
                        border: border,
                        accent: accent,
                      ),
                      const SizedBox(width: 8),
                      _HighlightTile(
                        icon: Iconsax.refresh,
                        label: '7-Day Returns',
                        surface: surface,
                        border: border,
                        accent: accent,
                      ),
                      const SizedBox(width: 8),
                      _HighlightTile(
                        icon: Iconsax.shield_tick,
                        label: 'Authentic',
                        surface: surface,
                        border: border,
                        accent: accent,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  if (widget.product.productType ==
                      ProductType.variable.toString()) ...[
                    AProductAttributes(product: widget.product),
                    const SizedBox(height: 12),
                  ],

                  /// Segmented Overview / Reviews Switcher
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: border),
                    ),
                    child: Obx(() {
                      final reviewCount =
                          reviewController.stats.value.totalReviews;
                      return Row(
                        children: [
                          Expanded(
                            child: _TabPill(
                              label: 'Overview',
                              selected: _selectedTab == 0,
                              dark: dark,
                              onTap: () => setState(() => _selectedTab = 0),
                            ),
                          ),
                          Expanded(
                            child: _TabPill(
                              label:
                                  'Reviews (${AFormatter.formatCount(reviewCount)})',
                              selected: _selectedTab == 1,
                              dark: dark,
                              onTap: () => setState(() => _selectedTab = 1),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),

                  const SizedBox(height: 16),

                  if (_selectedTab == 0)
                    ReadMoreText(
                      widget.product.description ?? 'No description provided.',
                      trimLines: 4,
                      trimMode: TrimMode.Line,
                      trimCollapsedText: ' Read more',
                      trimExpandedText: ' Show less',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: dark
                                ? AColors.textMutedDark
                                : AColors.textSecondary,
                            height: 1.6,
                          ),
                      moreStyle: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                      lessStyle: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    )
                  else
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: border),
                      ),
                      child: Obx(() {
                        final stats = reviewController.stats.value;
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  stats.totalReviews == 0
                                      ? 'No ratings yet'
                                      : '${stats.averageRating.toStringAsFixed(1)} / 5.0',
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${AFormatter.formatCount(stats.totalReviews)} customer reviews',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                            ElevatedButton(
                              onPressed: () => Get.to(
                                () => ProductReviewsScreens(
                                    product: widget.product),
                              ),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                              ),
                              child: const Text('See All'),
                            ),
                          ],
                        );
                      }),
                    ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  const _HighlightTile({
    required this.icon,
    required this.label,
    required this.surface,
    required this.border,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final Color surface, border, accent;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: accent),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.label,
    required this.selected,
    required this.dark,
    required this.onTap,
  });

  final String label;
  final bool selected, dark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? (dark ? AColors.dark : AColors.white)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected
                  ? (dark ? AColors.textWhite : AColors.textPrimary)
                  : (dark ? AColors.textMutedDark : AColors.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}
