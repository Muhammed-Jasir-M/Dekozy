import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/images/circular_image.dart';
import 'package:aurakart/common/widgets/shimmers/shimmer.dart';
import 'package:aurakart/features/personalization/controllers/user_controller.dart';
import 'package:aurakart/features/personalization/screens/profile/widgets/change_name.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'D';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final cardBg = darkMode ? AColors.darkContainer : AColors.white;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;

    return Scaffold(
      appBar: const AAppBar(showBackArrow: true, title: Text('Profile')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ASizes.defaultSpace),
          child: Column(
            children: [
              /// Centered Large Avatar Hero
              const SizedBox(height: 8),
              Center(
                child: Column(
                  children: [
                    Obx(() {
                      final networkImage =
                          controller.user.value.profilePicture;
                      return GestureDetector(
                        onTap: () => controller.uploadUserProfilePicture(),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: accent.withValues(alpha: 0.35),
                              width: 2,
                            ),
                          ),
                          child: controller.imageUploading.value
                              ? const AShimmerEffect(
                                  width: 112,
                                  height: 112,
                                  radius: 56,
                                )
                              : networkImage.isNotEmpty
                                  ? ACircularImage(
                                      width: 112,
                                      height: 112,
                                      image: networkImage,
                                      fit: BoxFit.cover,
                                      isNetworkImage: true,
                                    )
                                  : Container(
                                      width: 112,
                                      height: 112,
                                      decoration: BoxDecoration(
                                        color: surface,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          _initials(
                                              controller.user.value.fullName),
                                          style: TextStyle(
                                            fontSize: 34,
                                            fontWeight: FontWeight.w700,
                                            color: accent,
                                          ),
                                        ),
                                      ),
                                    ),
                        ),
                      );
                    }),

                    const SizedBox(height: 14),

                    /// Edit Photo Pill Button Below Avatar
                    OutlinedButton.icon(
                      onPressed: () => controller.uploadUserProfilePicture(),
                      icon: Icon(Iconsax.camera, size: 16, color: accent),
                      label: Text(
                        'Edit Photo',
                        style: TextStyle(
                          color: accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: surface,
                        side: BorderSide(color: border),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 9),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Obx(() => Text(
                          controller.user.value.fullName,
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        )),
                    const SizedBox(height: 4),
                    Obx(() => Text(
                          controller.user.value.email,
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        )),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// Clean Single Grouped Details Card
              Container(
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: border),
                ),
                child: Column(
                  children: [
                    Obx(() => _ProfileRow(
                          icon: Iconsax.user,
                          label: 'Full Name',
                          value: controller.user.value.fullName,
                          darkMode: darkMode,
                          trailing: TextButton(
                            onPressed: () => Get.to(() => const ChangeName()),
                            style: TextButton.styleFrom(
                              foregroundColor: accent,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                            ),
                            child: const Text(
                              'Edit',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        )),
                    const Divider(height: 1),
                    Obx(() => _ProfileRow(
                          icon: Iconsax.user_tag,
                          label: 'Username',
                          value: controller.user.value.username,
                          darkMode: darkMode,
                        )),
                    const Divider(height: 1),
                    Obx(() => _ProfileRow(
                          icon: Iconsax.sms,
                          label: 'Email',
                          value: controller.user.value.email,
                          darkMode: darkMode,
                        )),
                    const Divider(height: 1),
                    Obx(() => _ProfileRow(
                          icon: Iconsax.call,
                          label: 'Phone',
                          value: controller.user.value.phoneNumber.isEmpty
                              ? 'Not set'
                              : controller.user.value.phoneNumber,
                          darkMode: darkMode,
                        )),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// Close Account
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => controller.deleteAccountWarningPopup(),
                  icon: const Icon(Iconsax.trash,
                      color: AColors.error, size: 18),
                  label: const Text(
                    'Close Account',
                    style: TextStyle(color: AColors.error),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: AColors.error.withValues(alpha: 0.45),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.darkMode,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool darkMode;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: darkMode ? AColors.textMutedDark : AColors.textSecondary,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 2),
                Text(
                  value.isEmpty ? '—' : value,
                  style: Theme.of(context).textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
