import 'package:aurakart/features/chatbot/screen/chatbot_button.dart';
import 'package:aurakart/features/personalization/screens/settings/settings.dart';
import 'package:aurakart/features/shop/screens/home/home.dart';
import 'package:aurakart/features/shop/screens/store/store.dart';
import 'package:aurakart/features/shop/screens/wishlist/wishlist.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());

    return Scaffold(
      bottomNavigationBar: _DekozyNavBar(controller: controller),
      body: Stack(
        children: [
          Obx(() => controller.screens[controller.selectedIndex.value]),
          const ChatbotButton(),
        ],
      ),
    );
  }
}

class _DekozyNavBar extends StatelessWidget {
  const _DekozyNavBar({required this.controller});
  final NavigationController controller;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = dark ? AColors.dark : AColors.white;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: border, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Obx(
            () => Row(
              children: [
                _NavItem(
                  icon: Iconsax.home_2,
                  activeIcon: Iconsax.home_25,
                  label: 'Home',
                  selected: controller.selectedIndex.value == 0,
                  dark: dark,
                  onTap: () => controller.selectedIndex.value = 0,
                ),
                _NavItem(
                  icon: Iconsax.shop,
                  activeIcon: Iconsax.shop5,
                  label: 'Store',
                  selected: controller.selectedIndex.value == 1,
                  dark: dark,
                  onTap: () => controller.selectedIndex.value = 1,
                ),
                _NavItem(
                  icon: Iconsax.heart,
                  activeIcon: Iconsax.heart5,
                  label: 'Saved',
                  selected: controller.selectedIndex.value == 2,
                  dark: dark,
                  onTap: () => controller.selectedIndex.value = 2,
                ),
                _NavItem(
                  icon: Iconsax.user,
                  activeIcon: Iconsax.user,
                  label: 'Account',
                  selected: controller.selectedIndex.value == 3,
                  dark: dark,
                  onTap: () => controller.selectedIndex.value = 3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.dark,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final bool dark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = dark ? AColors.primaryDark : AColors.primary;
    final inactive = dark ? AColors.textMutedDark : AColors.textSecondary;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: selected
                    ? active.withValues(alpha: dark ? 0.16 : 0.08)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(
                selected ? activeIcon : icon,
                color: selected ? active : inactive,
                size: 21,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? active : inactive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  static NavigationController get instance => Get.find();

  final RxInt selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const StoreScreen(),
    const FavouriteScreen(),
    const SettingsScreen(),
  ];
}
