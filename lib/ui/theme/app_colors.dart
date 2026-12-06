import 'package:flutter/material.dart';

/// Raw Emerald Ledger palette. Only app_theme.dart and kharcha_colors.dart may
/// reference this class.
class AppColors {
  const AppColors._();

  // Brand
  static const Color brandSeed = Color(0xFF0F4C3A);
  static const Color brandPrimaryLight = Color(0xFF0F4C3A);
  static const Color brandContainerLight = Color(0xFFE5F2ED);
  static const Color brandOnContainerLight = Color(0xFF0A3327);

  static const Color brandPrimaryDark = Color(0xFF34D399);
  static const Color brandOnPrimaryDark = Color(0xFF062118);
  static const Color brandContainerDark = Color(0xFF133529);
  static const Color brandOnContainerDark = Color(0xFFA7F3D0);

  // Surfaces — Ivory Ledger (Light)
  static const Color canvasLight = Color(0xFFF5F7F5);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceAltLight = Color(0xFFEDF1EE);
  static const Color borderLight = Color(0xFFE2E8E4);
  static const Color inkLight = Color(0xFF101916);
  static const Color inkSecondaryLight = Color(0xFF4E5E58);

  // Surfaces — Obsidian Vault (Dark)
  static const Color canvasDark = Color(0xFF0B100E);
  static const Color surfaceDark = Color(0xFF131B18);
  static const Color surfaceAltDark = Color(0xFF1A2420);
  static const Color borderDark = Color(0xFF23302B);
  static const Color inkDark = Color(0xFFF2F6F4);
  static const Color inkSecondaryDark = Color(0xFF9CADAA);

  // Hero emerald gradient
  static const Color heroStartLight = Color(0xFF0D3F30);
  static const Color heroEndLight = Color(0xFF165B46);
  static const Color heroStartDark = Color(0xFF0F2E24);
  static const Color heroEndDark = Color(0xFF174637);
  static const Color heroOnSurface = Color(0xFFFFFFFF);

  // Semantic finance tokens
  static const Color positive = Color(0xFF0D7A5F);
  static const Color negative = Color(0xFFC23B3B);
  static const Color warning = Color(0xFFB45309);
  static const Color gold = Color(0xFF9A6B16);

  static const Color positiveDark = Color(0xFF34D399);
  static const Color negativeDark = Color(0xFFF87171);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color goldDark = Color(0xFFEAB308);

  // Harmonized jewel-tone category palette
  static const List<Color> categoryPalette = [
    Color(0xFF0F766E),
    Color(0xFFD97706),
    Color(0xFF4F46E5),
    Color(0xFF0369A1),
    Color(0xFFBE185D),
    Color(0xFF7C3AED),
    Color(0xFF2563EB),
    Color(0xFF0D9488),
    Color(0xFFC2410C),
    Color(0xFF64748B),
  ];
}
