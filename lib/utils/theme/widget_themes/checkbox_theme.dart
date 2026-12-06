import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class ACheckboxTheme {
  ACheckboxTheme._();

  static CheckboxThemeData lightCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    side: const BorderSide(color: AColors.textSecondary, width: 1.5),
    checkColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.selected) ? AColors.white : AColors.textPrimary),
    fillColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.selected) ? AColors.primary : Colors.transparent),
  );

  static CheckboxThemeData darkCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    side: const BorderSide(color: AColors.textMutedDark, width: 1.5),
    checkColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.selected) ? AColors.white : AColors.textWhite),
    fillColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.selected) ? AColors.primaryDark : Colors.transparent),
  );
}
