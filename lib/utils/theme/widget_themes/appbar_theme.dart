import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class AAppbarTheme {
  AAppbarTheme._();

  static const lightAppbarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: AColors.textPrimary, size: ASizes.iconMd),
    actionsIconTheme:
        IconThemeData(color: AColors.textPrimary, size: ASizes.iconMd),
    titleTextStyle: TextStyle(
      fontFamily: 'DMSans',
      fontSize: 18.0,
      fontWeight: FontWeight.w700,
      color: AColors.textPrimary,
      letterSpacing: -0.3,
    ),
  );

  static const darkAppbarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: AColors.textWhite, size: ASizes.iconMd),
    actionsIconTheme:
        IconThemeData(color: AColors.textWhite, size: ASizes.iconMd),
    titleTextStyle: TextStyle(
      fontFamily: 'DMSans',
      fontSize: 18.0,
      fontWeight: FontWeight.w700,
      color: AColors.textWhite,
      letterSpacing: -0.3,
    ),
  );
}
