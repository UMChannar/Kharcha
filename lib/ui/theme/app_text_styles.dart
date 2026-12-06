import 'package:flutter/material.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static TextTheme textTheme(Brightness brightness) {
    final typography = Typography.material2021();
    final base = brightness == Brightness.dark
        ? typography.white
        : typography.black;
    return base.copyWith(
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  static TextStyle money(TextTheme theme) =>
      (theme.titleMedium ?? const TextStyle()).copyWith(
        fontFeatures: _tabular,
        fontWeight: FontWeight.w600,
      );

  static TextStyle moneyLarge(TextTheme theme) =>
      (theme.headlineSmall ?? const TextStyle()).copyWith(
        fontFeatures: _tabular,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      );

  static TextStyle moneyHero(TextTheme theme) =>
      (theme.headlineMedium ?? const TextStyle()).copyWith(
        fontFeatures: _tabular,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
      );

  static TextStyle sectionLabel(TextTheme theme, Color color) =>
      (theme.labelMedium ?? const TextStyle()).copyWith(
        color: color,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.7,
      );
}
