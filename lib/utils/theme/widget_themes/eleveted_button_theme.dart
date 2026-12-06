import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class AElevetedButtonTheme {
  AElevetedButtonTheme._();

  static final lightElevetedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: AColors.white,
      backgroundColor: AColors.buttonPrimary, // Deep Slate Ink #0F172A
      disabledForegroundColor: AColors.textSecondary,
      disabledBackgroundColor: AColors.buttonDisabled,
      side: const BorderSide(color: AColors.buttonPrimary),
      padding: const EdgeInsets.symmetric(
          vertical: ASizes.buttonHeight, horizontal: 20),
      textStyle: const TextStyle(
        fontSize: 15.0,
        color: AColors.white,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ASizes.buttonRadius),
      ),
    ),
  );

  static final darkElevetedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: AColors.white,
      backgroundColor: AColors.primaryDark,
      disabledForegroundColor: AColors.textMutedDark,
      disabledBackgroundColor: AColors.darkContainer,
      side: const BorderSide(color: AColors.primaryDark),
      padding: const EdgeInsets.symmetric(
          vertical: ASizes.buttonHeight, horizontal: 20),
      textStyle: const TextStyle(
        fontSize: 15.0,
        color: AColors.white,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ASizes.buttonRadius),
      ),
    ),
  );
}
