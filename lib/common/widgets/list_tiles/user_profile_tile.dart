import 'package:aurakart/common/widgets/images/circular_image.dart';
import 'package:aurakart/common/widgets/shimmers/shimmer.dart';
import 'package:aurakart/features/personalization/controllers/user_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AUserProfileTile extends StatelessWidget {
  const AUserProfileTile({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AColors.primaryDark : AColors.primary;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      leading: Obx(
        () => controller.profileLoading.value
            ? const AShimmerEffect(width: 52, height: 52, radius: 52)
            : ACircularImage(
                image: controller.user.value.profilePicture.isNotEmpty
                    ? controller.user.value.profilePicture
                    : AImages.user,
                isNetworkImage:
                    controller.user.value.profilePicture.isNotEmpty,
                width: 52,
                height: 52,
                padding: 0,
              ),
      ),
      title: Obx(
        () => controller.profileLoading.value
            ? const AShimmerEffect(width: 110, height: 18)
            : Text(
                controller.user.value.fullName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
      ),
      subtitle: Obx(
        () => Text(
          controller.user.value.email,
          style: Theme.of(context).textTheme.bodySmall,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: Icon(Iconsax.edit, color: accent, size: 20),
      ),
    );
  }
}
