import 'package:aurakart/common/widgets/images/rounded_image.dart';
import 'package:aurakart/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:aurakart/common/widgets/texts/product_title_text.dart';
import 'package:aurakart/features/shop/models/cart_item.model.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class ACartitem extends StatelessWidget {
  const ACartitem({super.key, required this.cartItem});

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);

    return Row(
      children: [
        ARoundedImage(
          imageUrl: cartItem.image ?? '',
          isNetworkImage: true,
          width: 64,
          height: 64,
          borderRadius: 10,
          padding: const EdgeInsets.all(ASizes.xs),
          backgroundColor:
              darkMode ? AColors.darkContainer : AColors.lightContainer,
          border: Border.all(
            color: darkMode ? AColors.borderDark : AColors.borderPrimary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ABrandTitleWithVerifiedIcon(title: cartItem.brandName ?? ''),
              const SizedBox(height: 2),
              AProductTitleText(title: cartItem.title, maxlines: 1),
              if ((cartItem.selectedVariation ?? {}).isNotEmpty) ...[
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    children: (cartItem.selectedVariation ?? {})
                        .entries
                        .map(
                          (e) => TextSpan(
                            children: [
                              TextSpan(
                                text: '${e.key}: ',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              TextSpan(
                                text: '${e.value}  ',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
