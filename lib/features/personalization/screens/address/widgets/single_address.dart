import 'package:aurakart/common/widgets/custom_shapes/container/rounded_container.dart';
import 'package:aurakart/features/personalization/controllers/address_controller.dart';
import 'package:aurakart/features/personalization/models/address_model.dart';
import 'package:aurakart/features/personalization/screens/address/add_new_address.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ASingleAddress extends StatelessWidget {
  const ASingleAddress({
    super.key,
    required this.address,
    required this.onTap,
  });

  final AddressModel address;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    final darkMode = AHelperFunctions.isDarkMode(context);
    final accent = darkMode ? AColors.primaryDark : AColors.primary;

    return Obx(
      () {
        final selectedAddressId = controller.selectedAddress.value.id;
        final selectedAddress = selectedAddressId == address.id;

        return InkWell(
          borderRadius: BorderRadius.circular(ASizes.cardRadiusLg),
          onTap: onTap,
          child: ARoundedContainer(
            width: double.infinity,
            showBorder: true,
            backgroundColor: selectedAddress
                ? accent.withValues(alpha: darkMode ? 0.14 : 0.06)
                : (darkMode ? AColors.darkContainer : AColors.white),
            borderColor: selectedAddress
                ? accent
                : (darkMode ? AColors.borderDark : AColors.borderPrimary),
            margin: const EdgeInsets.only(bottom: ASizes.spaceBtwItems),
            padding: const EdgeInsets.all(ASizes.md),
            child: Stack(
              children: [
                Positioned(
                  right: 0,
                  top: 0,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () => Get.to(
                          () => AddNewAddressscreen(addressToEdit: address),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            Iconsax.edit_2,
                            size: 18,
                            color: darkMode
                                ? AColors.textMutedDark
                                : AColors.textSecondary,
                          ),
                        ),
                      ),
                      if (selectedAddress) ...[
                        const SizedBox(width: 6),
                        Icon(Iconsax.tick_circle5, color: accent, size: 20),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 56),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        address.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        address.formattedPhoneNo,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        address.toString(),
                        softWrap: true,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
