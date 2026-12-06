import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/layouts/grid_layout.dart';
import 'package:aurakart/common/widgets/products/product-cards/product_card_vertical.dart';
import 'package:aurakart/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aurakart/features/shop/controllers/product/favourites_controller.dart';
import 'package:aurakart/navigation_menu.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/cloud_helper_functions.dart';
import 'package:aurakart/utils/loaders/animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = FavouritesController.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AColors.primaryDark : AColors.primary;

    return Scaffold(
      appBar: AAppBar(
        title: Text(
          'Saved',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          TextButton(
            onPressed: () {
              NavigationController.instance.selectedIndex.value = 0;
            },
            style: TextButton.styleFrom(foregroundColor: accent),
            child: const Text(
              'Browse',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            ASizes.defaultSpace,
            ASizes.sm,
            ASizes.defaultSpace,
            80,
          ),
          child: Obx(
            () => FutureBuilder(
              future: controller.favoriteProducts(),
              builder: (context, snapshot) {
                final emptyWidget = AAnimationLoaderWidget(
                  text: 'Nothing saved yet',
                  animation: AImages.pencilAnimaton,
                  showAction: true,
                  actionText: 'Browse pieces',
                  onActionPressed: () {
                    NavigationController.instance.selectedIndex.value = 0;
                  },
                );

                const loader = AVerticalProductShimmer(itemCount: 6);

                final widget = ACloudHelperFunctions.checkMultiRecordState(
                  snapshot: snapshot,
                  loader: loader,
                  nothingFound: emptyWidget,
                );

                if (widget != null) return widget;

                final products = snapshot.data!;

                return AGridLayout(
                  itemCount: products.length,
                  itemBuilder: (_, index) =>
                      AProductCardVertical(product: products[index]),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
