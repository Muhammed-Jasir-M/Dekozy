import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:aurakart/utils/theme/widget_themes/appbar_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/bottom_sheet_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/checkbox_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/chip_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/eleveted_button_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/outlined_button_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/text_field_theme.dart';
import 'package:aurakart/utils/theme/widget_themes/text_theme.dart';

class AAppTheme {
  AAppTheme._();

  // Light Theme — Klein Blue Minimal
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'DMSans',
    brightness: Brightness.light,
    primaryColor: AColors.primary,
    disabledColor: AColors.grey,
    scaffoldBackgroundColor: AColors.light,
    dividerColor: AColors.borderPrimary,
    colorScheme: const ColorScheme.light(
      primary: AColors.primary,
      secondary: AColors.secondary,
      surface: AColors.lightContainer,
      onPrimary: AColors.white,
      onSecondary: AColors.white,
      onSurface: AColors.textPrimary,
      error: AColors.error,
    ),
    textTheme: ATextTheme.lightTextTheme,
    elevatedButtonTheme: AElevetedButtonTheme.lightElevetedButtonTheme,
    appBarTheme: AAppbarTheme.lightAppbarTheme,
    bottomSheetTheme: ABottomSheetTheme.lightBottomSheetTheme,
    checkboxTheme: ACheckboxTheme.lightCheckboxTheme,
    outlinedButtonTheme: AOutlinedButtonTheme.lightOutlineButtonTheme,
    chipTheme: AChipTheme.lightChipTheme,
    inputDecorationTheme: ATextFieldTheme.lightInputDecorationTheme,
  );

  // Dark Theme — Midnight Navy & Blue Accent
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'DMSans',
    brightness: Brightness.dark,
    primaryColor: AColors.primaryDark,
    disabledColor: AColors.borderDark,
    scaffoldBackgroundColor: AColors.dark,
    dividerColor: AColors.borderDark,
    colorScheme: const ColorScheme.dark(
      primary: AColors.primaryDark,
      secondary: AColors.textWhite,
      surface: AColors.darkContainer,
      onPrimary: AColors.white,
      onSecondary: AColors.dark,
      onSurface: AColors.textWhite,
      error: AColors.error,
    ),
    textTheme: ATextTheme.darkTextTheme,
    elevatedButtonTheme: AElevetedButtonTheme.darkElevetedButtonTheme,
    appBarTheme: AAppbarTheme.darkAppbarTheme,
    bottomSheetTheme: ABottomSheetTheme.darkBottomSheetTheme,
    checkboxTheme: ACheckboxTheme.darkCheckboxTheme,
    outlinedButtonTheme: AOutlinedButtonTheme.darkOutlineButtonTheme,
    chipTheme: AChipTheme.darkChipTheme,
    inputDecorationTheme: ATextFieldTheme.darkInputDecorationTheme,
  );
}
