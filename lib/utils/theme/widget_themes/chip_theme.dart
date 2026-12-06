import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class AChipTheme {
  AChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: AColors.lightContainer,
    backgroundColor: AColors.lightContainer,
    labelStyle: const TextStyle(
      color: AColors.textPrimary,
      fontSize: 13,
      fontWeight: FontWeight.w500,
    ),
    selectedColor: AColors.primary,
    checkmarkColor: AColors.white,
    side: const BorderSide(color: AColors.borderPrimary),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
  );

  static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: AColors.darkContainer,
    backgroundColor: AColors.darkContainer,
    labelStyle: const TextStyle(
      color: AColors.textWhite,
      fontSize: 13,
      fontWeight: FontWeight.w500,
    ),
    selectedColor: AColors.primaryDark,
    checkmarkColor: AColors.white,
    side: const BorderSide(color: AColors.borderDark),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
  );
}
