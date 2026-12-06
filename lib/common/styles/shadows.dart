import 'package:flutter/material.dart';

class AShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: const Color(0xFF0F172A).withValues(alpha: 0.04),
    blurRadius: 12,
    spreadRadius: 0,
    offset: const Offset(0, 4),
  );

  static final horizontalProductShadow = BoxShadow(
    color: const Color(0xFF0F172A).withValues(alpha: 0.04),
    blurRadius: 10,
    spreadRadius: 0,
    offset: const Offset(0, 2),
  );
}
