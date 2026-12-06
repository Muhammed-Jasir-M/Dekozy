import 'package:flutter/material.dart';
import 'package:aurakart/utils/constants/colors.dart';

class ATextTheme {
  ATextTheme._();

  static const _font = 'DMSans';

  static TextTheme lightTextTheme = const TextTheme(
    headlineLarge: TextStyle(
      fontFamily: _font,
      fontSize: 30.0,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.6,
      height: 1.15,
      color: AColors.textPrimary,
    ),
    headlineMedium: TextStyle(
      fontFamily: _font,
      fontSize: 22.0,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      height: 1.2,
      color: AColors.textPrimary,
    ),
    headlineSmall: TextStyle(
      fontFamily: _font,
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
      color: AColors.textPrimary,
    ),
    titleLarge: TextStyle(
      fontFamily: _font,
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      color: AColors.textPrimary,
    ),
    titleMedium: TextStyle(
      fontFamily: _font,
      fontSize: 15.0,
      fontWeight: FontWeight.w600,
      color: AColors.textPrimary,
    ),
    titleSmall: TextStyle(
      fontFamily: _font,
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AColors.textPrimary,
    ),
    bodyLarge: TextStyle(
      fontFamily: _font,
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AColors.textPrimary,
    ),
    bodyMedium: TextStyle(
      fontFamily: _font,
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: AColors.textPrimary,
    ),
    bodySmall: TextStyle(
      fontFamily: _font,
      fontSize: 13.0,
      fontWeight: FontWeight.w400,
      color: AColors.textSecondary,
    ),
    labelLarge: TextStyle(
      fontFamily: _font,
      fontSize: 12.0,
      fontWeight: FontWeight.w600,
      color: AColors.textPrimary,
    ),
    labelMedium: TextStyle(
      fontFamily: _font,
      fontSize: 12.0,
      fontWeight: FontWeight.w400,
      color: AColors.textSecondary,
    ),
    labelSmall: TextStyle(
      fontFamily: _font,
      fontSize: 11.0,
      fontWeight: FontWeight.w500,
      color: AColors.textSecondary,
    ),
  );

  static TextTheme darkTextTheme = const TextTheme(
    headlineLarge: TextStyle(
      fontFamily: _font,
      fontSize: 30.0,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.6,
      height: 1.15,
      color: AColors.textWhite,
    ),
    headlineMedium: TextStyle(
      fontFamily: _font,
      fontSize: 22.0,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      height: 1.2,
      color: AColors.textWhite,
    ),
    headlineSmall: TextStyle(
      fontFamily: _font,
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
      color: AColors.textWhite,
    ),
    titleLarge: TextStyle(
      fontFamily: _font,
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      color: AColors.textWhite,
    ),
    titleMedium: TextStyle(
      fontFamily: _font,
      fontSize: 15.0,
      fontWeight: FontWeight.w600,
      color: AColors.textWhite,
    ),
    titleSmall: TextStyle(
      fontFamily: _font,
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AColors.textWhite,
    ),
    bodyLarge: TextStyle(
      fontFamily: _font,
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AColors.textWhite,
    ),
    bodyMedium: TextStyle(
      fontFamily: _font,
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: AColors.textWhite,
    ),
    bodySmall: TextStyle(
      fontFamily: _font,
      fontSize: 13.0,
      fontWeight: FontWeight.w400,
      color: AColors.textMutedDark,
    ),
    labelLarge: TextStyle(
      fontFamily: _font,
      fontSize: 12.0,
      fontWeight: FontWeight.w600,
      color: AColors.textWhite,
    ),
    labelMedium: TextStyle(
      fontFamily: _font,
      fontSize: 12.0,
      fontWeight: FontWeight.w400,
      color: AColors.textMutedDark,
    ),
    labelSmall: TextStyle(
      fontFamily: _font,
      fontSize: 11.0,
      fontWeight: FontWeight.w500,
      color: AColors.textMutedDark,
    ),
  );
}
