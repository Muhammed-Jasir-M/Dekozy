import 'package:aurakart/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:aurakart/features/shop/screens/search/search.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AHomeAppbar extends StatelessWidget {
  const AHomeAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AColors.primaryDark : AColors.primary;
    final surface = dark ? AColors.darkContainer : AColors.lightContainer;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          ASizes.defaultSpace,
          12,
          ASizes.defaultSpace,
          10,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Brand Mark + Wordmark
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: dark ? AColors.white : AColors.buttonPrimary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'D',
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: dark ? AColors.dark : AColors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'DEKOZY',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(width: 4),
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),

            /// Compact Search Icon + Bag Pill
            Row(
              children: [
                GestureDetector(
                  onTap: () => Get.to(
                    () => const SearchScreen(),
                    transition: Transition.fadeIn,
                    duration: const Duration(milliseconds: 180),
                  ),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: border),
                    ),
                    child: Icon(
                      Iconsax.search_normal_1,
                      size: 18,
                      color: dark ? AColors.textWhite : AColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const ACartCouterIcon(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
