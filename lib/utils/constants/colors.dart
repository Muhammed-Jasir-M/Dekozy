import 'package:flutter/material.dart';

/// Klein Blue Minimal color system for Dekozy.
class AColors {
  AColors._();

  // Brand & Accent
  static const Color primary = Color(0xFF0047AB); // Klein Blue
  static const Color primaryDark = Color(0xFF3B82F6); // Dark-mode blue accent
  static const Color secondary = Color(0xFF0F172A); // Deep Slate Ink
  static const Color accent = Color(0xFFDBEAFE); // Soft Ice Blue tint

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMutedDark = Color(0xFF94A3B8);
  static const Color textWhite = Color(0xFFF8FAFC);

  // Surface & Background Colors
  static const Color light = Color(0xFFFFFFFF);
  static const Color dark = Color(0xFF0B0F19);
  static const Color primaryBackground = Color(0xFFF1F5F9);

  // Container Surfaces
  static const Color lightContainer = Color(0xFFF1F5F9);
  static const Color darkContainer = Color(0xFF151C2C);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF0F172A);
  static const Color buttonSecondary = Color(0xFF64748B);
  static const Color buttonDisabled = Color(0xFFCBD5E1);

  // Hairline Border Colors
  static const Color borderPrimary = Color(0xFFE2E8F0);
  static const Color borderSecondary = Color(0xFFF1F5F9);
  static const Color borderDark = Color(0xFF1E293B);

  // Semantic Status Colors (flat, restrained)
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFD97706);
  static const Color info = Color(0xFF0047AB);

  // Neutral Scale
  static const Color black = Color(0xFF0F172A);
  static const Color darkerGrey = Color(0xFF151C2C);
  static const Color darkGrey = Color(0xFF64748B);
  static const Color grey = Color(0xFFE2E8F0);
  static const Color softGrey = Color(0xFFF1F5F9);
  static const Color lightGrey = Color(0xFFF8FAFC);
  static const Color white = Color(0xFFFFFFFF);

  /// Helper to pick accent color by theme brightness.
  static Color accentOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? primaryDark : primary;

  /// Helper to pick surface color by theme brightness.
  static Color surfaceOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkContainer
          : lightContainer;

  /// Helper to pick hairline border color by theme brightness.
  static Color borderOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? borderDark
          : borderPrimary;
}
