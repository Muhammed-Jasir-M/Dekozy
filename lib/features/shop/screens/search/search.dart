import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/layouts/grid_layout.dart';
import 'package:aurakart/common/widgets/products/product-cards/product_card_vertical.dart';
import 'package:aurakart/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aurakart/features/shop/controllers/search_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchProductController());
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = dark ? AColors.dark : AColors.white;

    return Scaffold(
      backgroundColor: bg,
      appBar: const AAppBar(title: Text('Search'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ASizes.defaultSpace),
          child: Column(
            children: [
              TextField(
                controller: controller.searchTextController,
                onChanged: (query) {
                  controller.searchProducts(query.trim());
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(Iconsax.search_normal_1),
                  hintText: 'Search lamps, ceramics, throws...',
                  suffixIcon: IconButton(
                    icon: const Icon(Iconsax.close_circle, size: 19),
                    onPressed: () {
                      controller.searchTextController.clear();
                      controller.searchProducts('');
                    },
                  ),
                ),
              ),
              const SizedBox(height: ASizes.spaceBtwItems),
              Obx(
                () => controller.isFetching.value
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: ASizes.sm),
                        child: LinearProgressIndicator(),
                      )
                    : const SizedBox.shrink(),
              ),
              Obx(
                () {
                  if (controller.isLoading.value) {
                    return const AVerticalProductShimmer();
                  }

                  if (controller.searchTextController.text.trim().isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: Text(
                          'Type a product or brand name to search',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: dark
                                    ? AColors.textMutedDark
                                    : AColors.textSecondary,
                              ),
                        ),
                      ),
                    );
                  }

                  if (controller.filteredProducts.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: Text(
                          'No matching products found.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    );
                  }

                  return AGridLayout(
                    itemCount: controller.filteredProducts.length,
                    itemBuilder: (_, index) => AProductCardVertical(
                      product: controller.filteredProducts[index],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
