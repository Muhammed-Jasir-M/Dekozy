import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/device/device_utility.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class ATabBar extends StatelessWidget implements PreferredSizeWidget {
  const ATabBar({
    super.key,
    required this.tabs,
  });

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final darkMode = AHelperFunctions.isDarkMode(context);
    final accent = darkMode ? AColors.primaryDark : AColors.primary;

    return Container(
      decoration: BoxDecoration(
        color: darkMode ? AColors.dark : AColors.white,
        border: Border(
          bottom: BorderSide(
            color: darkMode ? AColors.borderDark : AColors.borderPrimary,
          ),
        ),
      ),
      child: TabBar(
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        dividerColor: Colors.transparent,
        indicatorColor: accent,
        indicatorWeight: 2.5,
        labelColor: accent,
        unselectedLabelColor:
            darkMode ? AColors.textMutedDark : AColors.textSecondary,
        labelStyle: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        tabs: tabs,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(ADeviceUtils.getAppBarHeight());
}
