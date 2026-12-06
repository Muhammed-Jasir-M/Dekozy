import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/appbar/tabbar.dart';
import 'package:aurakart/common/widgets/custom_shapes/container/search_container.dart';
import 'package:aurakart/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:aurakart/features/shop/controllers/brand_controller.dart';
import 'package:aurakart/features/shop/controllers/category_controller.dart';
import 'package:aurakart/features/shop/screens/search/search.dart';
import 'package:aurakart/features/shop/screens/store/widgets/category_tab.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = CategoryController.instance.featuredCategories;
    Get.put(BrandController());

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: const [
            ACartCouterIcon(),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                ASizes.defaultSpace,
                8,
                ASizes.defaultSpace,
                10,
              ),
              child: ASearchContainer(
                text: 'Search in Store',
                padding: EdgeInsets.zero,
                onTap: () => Get.to(
                  () => const SearchScreen(),
                  transition: Transition.fadeIn,
                  duration: const Duration(milliseconds: 180),
                ),
              ),
            ),
            ATabBar(
              tabs: categories
                  .map((category) => Tab(child: Text(category.name)))
                  .toList(),
            ),
            Expanded(
              child: TabBarView(
                children: categories
                    .map((category) => ACategoryTab(category: category))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
