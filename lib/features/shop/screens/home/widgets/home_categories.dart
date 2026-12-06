import 'package:aurakart/common/widgets/images/circular_image.dart';
import 'package:aurakart/common/widgets/shimmers/category_shimmer.dart';
import 'package:aurakart/features/shop/controllers/category_controller.dart';
import 'package:aurakart/features/shop/screens/sub_category/sub_catogories.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AHomeCategories extends StatelessWidget {
  const AHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.put(CategoryController());
    final dark = Theme.of(context).brightness == Brightness.dark;
    final surface = dark ? AColors.darkContainer : AColors.lightContainer;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;

    return Obx(
      () {
        if (categoryController.isLoading.value) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
            child: ACategoryShimmer(),
          );
        }

        if (categoryController.featuredCategories.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
            child: Text(
              'No categories available',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          );
        }

        return SizedBox(
          height: 44,
          child: ListView.separated(
            padding:
                const EdgeInsets.symmetric(horizontal: ASizes.defaultSpace),
            scrollDirection: Axis.horizontal,
            itemCount: categoryController.featuredCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, index) {
              final category = categoryController.featuredCategories[index];
              return GestureDetector(
                onTap: () =>
                    Get.to(() => SubCategoriesScreen(category: category)),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ACircularImage(
                        image: category.image,
                        isNetworkImage: true,
                        width: 30,
                        height: 30,
                        padding: 4,
                        backgroundColor:
                            dark ? AColors.dark : AColors.white,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        category.name,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
