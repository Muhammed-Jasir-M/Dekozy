import 'package:flutter/material.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';

class ATextFieldTheme {
  ATextFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    filled: true,
    fillColor: AColors.lightContainer,
    prefixIconColor: AColors.textSecondary,
    suffixIconColor: AColors.textSecondary,
    labelStyle: const TextStyle(
      fontSize: ASizes.fontSizeMd,
      color: AColors.textSecondary,
    ),
    hintStyle: const TextStyle(
      fontSize: ASizes.fontSizeSm,
      color: AColors.textSecondary,
    ),
    errorStyle: const TextStyle(fontStyle: FontStyle.normal, fontSize: 12),
    floatingLabelStyle: const TextStyle(
      color: AColors.primary,
      fontWeight: FontWeight.w500,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AColors.borderPrimary),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AColors.borderPrimary),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: AColors.primary),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: AColors.error),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    filled: true,
    fillColor: AColors.darkContainer,
    prefixIconColor: AColors.textMutedDark,
    suffixIconColor: AColors.textMutedDark,
    labelStyle: const TextStyle(
      fontSize: ASizes.fontSizeMd,
      color: AColors.textMutedDark,
    ),
    hintStyle: const TextStyle(
      fontSize: ASizes.fontSizeSm,
      color: AColors.textMutedDark,
    ),
    errorStyle: const TextStyle(fontStyle: FontStyle.normal, fontSize: 12),
    floatingLabelStyle: const TextStyle(
      color: AColors.primaryDark,
      fontWeight: FontWeight.w500,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AColors.borderDark),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AColors.borderDark),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: AColors.primaryDark),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(ASizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1.5, color: AColors.error),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
  );
}
