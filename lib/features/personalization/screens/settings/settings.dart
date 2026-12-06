import 'dart:ui';
import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/images/circular_image.dart';
import 'package:aurakart/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:aurakart/common/widgets/shimmers/shimmer.dart';
import 'package:aurakart/data/repositories/authentication/authentication_repository.dart';
import 'package:aurakart/features/personalization/controllers/user_controller.dart';
import 'package:aurakart/features/personalization/screens/address/address.dart';
import 'package:aurakart/features/personalization/screens/profile/profile.dart';
import 'package:aurakart/features/shop/screens/cart/cart.dart';
import 'package:aurakart/features/shop/screens/order/order.dart';
import 'package:aurakart/features/shop/screens/search/search.dart';
import 'package:aurakart/features/shop/screens/wishlist/wishlist.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'D';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final userController = Get.put(UserController());
    final dark = Theme.of(context).brightness == Brightness.dark;
    final surface = dark ? AColors.darkContainer : AColors.lightContainer;
    final cardBg = dark ? AColors.darkContainer : AColors.white;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;
    final accent = dark ? AColors.primaryDark : AColors.primary;

    return Scaffold(
      appBar: AAppBar(
        title: Text(
          'Account',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            onPressed: () => Get.to(
              () => const SearchScreen(),
              transition: Transition.fadeIn,
              duration: const Duration(milliseconds: 180),
            ),
            icon: const Icon(Iconsax.search_normal_1),
          ),
          const ACartCouterIcon(),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            ASizes.defaultSpace,
            ASizes.sm,
            ASizes.defaultSpace,
            90,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Compact Horizontal Profile Row
              GestureDetector(
                onTap: () => Get.to(() => const ProfileScreen()),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                  ),
                  child: Row(
                    children: [
                      Obx(() {
                        if (userController.profileLoading.value) {
                          return const AShimmerEffect(
                              width: 56, height: 56, radius: 28);
                        }
                        final pic = userController.user.value.profilePicture;
                        if (pic.isNotEmpty) {
                          return ACircularImage(
                            image: pic,
                            isNetworkImage: true,
                            width: 56,
                            height: 56,
                            padding: 0,
                          );
                        }
                        return Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: accent.withValues(alpha: 0.3)),
                          ),
                          child: Center(
                            child: Text(
                              _initials(userController.user.value.fullName),
                              style: TextStyle(
                                fontFamily: 'DMSans',
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: accent,
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(() => Text(
                                  userController.user.value.fullName.isEmpty
                                      ? 'Dekozy Member'
                                      : userController.user.value.fullName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                )),
                            const SizedBox(height: 2),
                            Obx(() => Text(
                                  userController.user.value.email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                )),
                          ],
                        ),
                      ),
                      Icon(
                        Iconsax.arrow_right_3,
                        size: 18,
                        color: dark
                            ? AColors.darkGrey
                            : AColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// 2x2 Quick Action Cards
              Row(
                children: [
                  _QuickTile(
                    icon: Iconsax.box_1,
                    label: 'My Orders',
                    cardBg: cardBg,
                    border: border,
                    accent: accent,
                    onTap: () => Get.to(() => const OrderScreen()),
                  ),
                  const SizedBox(width: 10),
                  _QuickTile(
                    icon: Iconsax.heart,
                    label: 'Saved',
                    cardBg: cardBg,
                    border: border,
                    accent: accent,
                    onTap: () => Get.to(() => const FavouriteScreen()),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _QuickTile(
                    icon: Iconsax.location,
                    label: 'Addresses',
                    cardBg: cardBg,
                    border: border,
                    accent: accent,
                    onTap: () => Get.to(() => const UserAddressScreen()),
                  ),
                  const SizedBox(width: 10),
                  _QuickTile(
                    icon: Iconsax.shopping_bag,
                    label: 'My Bag',
                    cardBg: cardBg,
                    border: border,
                    accent: accent,
                    onTap: () => Get.to(() => const CartScreen()),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Appearance Toggle Card
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: border),
                ),
                child: Obx(() {
                  final tc = ThemeController.instance;
                  return Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: dark ? 0.14 : 0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          tc.isDarkMode.value ? Iconsax.moon : Iconsax.sun_1,
                          size: 20,
                          color: accent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Appearance',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              tc.isDarkMode.value ? 'Dark theme' : 'Light theme',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: tc.isDarkMode.value,
                        onChanged: (_) => tc.toggleTheme(),
                        activeThumbColor: accent,
                      ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 24),

              /// Sign Out
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Get.dialog(
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                      child: AlertDialog(
                        backgroundColor:
                            dark ? AColors.darkContainer : AColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(ASizes.cardRadiusLg),
                        ),
                        title: const Text('Sign out',
                            textAlign: TextAlign.center),
                        content: const Text(
                          'Are you sure you want to sign out of Dekozy?',
                          textAlign: TextAlign.center,
                        ),
                        actionsPadding: const EdgeInsets.all(ASizes.md),
                        actions: [
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => Get.back(),
                                  child: const Text('Cancel'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () =>
                                      AuthenticationRepository.instance
                                          .logout(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AColors.error,
                                    side:
                                        const BorderSide(color: AColors.error),
                                  ),
                                  child: const Text('Sign out'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    barrierColor: Colors.black.withValues(alpha: 0.35),
                  ),
                  child: const Text('Sign out'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
    required this.cardBg,
    required this.border,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color cardBg, border, accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: accent),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
