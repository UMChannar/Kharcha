import 'package:flutter/material.dart';

/// Raw palette. Only app_theme.dart and kharcha_colors.dart may reference this.
class AppColors {
  const AppColors._();

  static const Color brandSeed = Color(0xFF1B5E20);
  static const Color positive = Color(0xFF2E7D32);
  static const Color negative = Color(0xFFC62828);
  static const Color warning = Color(0xFFEF6C00);
  static const Color positiveDark = Color(0xFF81C784);
  static const Color negativeDark = Color(0xFFEF9A9A);
  static const Color warningDark = Color(0xFFFFB74D);

  static const List<Color> categoryPalette = [
    Color(0xFFE57373),
    Color(0xFFFFB74D),
    Color(0xFFFFD54F),
    Color(0xFF81C784),
    Color(0xFF4DB6AC),
    Color(0xFF4FC3F7),
    Color(0xFF7986CB),
    Color(0xFFBA68C8),
    Color(0xFFF06292),
    Color(0xFFA1887F),
  ];
}
