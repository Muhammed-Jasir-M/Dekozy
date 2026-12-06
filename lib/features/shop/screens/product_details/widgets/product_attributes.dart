import 'package:aurakart/common/widgets/chips/choice_chips.dart';
import 'package:aurakart/common/widgets/custom_shapes/container/rounded_container.dart';
import 'package:aurakart/common/widgets/texts/product_price_text.dart';
import 'package:aurakart/common/widgets/texts/product_title_text.dart';
import 'package:aurakart/common/widgets/texts/section_heading.dart';
import 'package:aurakart/features/shop/controllers/product/variation_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AProductAttributes extends StatelessWidget {
  const AProductAttributes({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);
    final controller = Get.put(VariationController());
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (controller.selectedVariation.value.id.isNotEmpty)
            ARoundedContainer(
              backgroundColor: surface,
              showBorder: true,
              borderColor: border,
              padding: const EdgeInsets.all(ASizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          if (controller.selectedVariation.value.salePrice > 0) ...[
                            Text(
                              '\u{20B9}${controller.selectedVariation.value.price}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall!
                                  .apply(decoration: TextDecoration.lineThrough),
                            ),
                            const SizedBox(width: 8),
                          ],
                          AProductPriceText(
                              price: controller.getVariationPrice()),
                        ],
                      ),
                      Text(
                        controller.variationStockStatus.value,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                  if ((controller.selectedVariation.value.description ?? '')
                      .isNotEmpty) ...[
                    const SizedBox(height: 8),
                    AProductTitleText(
                      title: controller.selectedVariation.value.description ?? '',
                      smallSize: true,
                      maxlines: 4,
                    ),
                  ],
                ],
              ),
            ),
          const SizedBox(height: ASizes.spaceBtwItems),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: product.productAttributes!
                .map(
                  (attribute) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ASectionHeading(
                        title: attribute.name ?? '',
                        showActionbutton: false,
                      ),
                      const SizedBox(height: 8),
                      Obx(
                        () => Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: attribute.values!.map(
                            (attributeValue) {
                              final isSelected = controller
                                      .selectedAttributes[attribute.name] ==
                                  attributeValue;

                              final available = controller
                                  .getAttributesAvailabilityInVariation(
                                    product.productVariations!,
                                    attribute.name!,
                                  )
                                  .contains(attributeValue);

                              return AChoiceChip(
                                text: attributeValue,
                                selected: isSelected,
                                onSelected: available
                                    ? (selected) {
                                        if (selected && available) {
                                          controller.onAttributeSelected(
                                            product,
                                            attribute.name ?? '',
                                            attributeValue,
                                          );
                                        }
                                      }
                                    : null,
                              );
                            },
                          ).toList(),
                        ),
                      ),
                      const SizedBox(height: ASizes.spaceBtwItems),
                    ],
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
