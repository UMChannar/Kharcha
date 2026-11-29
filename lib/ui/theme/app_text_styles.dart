import 'package:flutter/material.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static TextTheme textTheme(Brightness brightness) {
    final typography = Typography.material2021();
    return brightness == Brightness.dark ? typography.white : typography.black;
  }

  static TextStyle money(TextTheme theme) =>
      (theme.titleMedium ?? const TextStyle()).copyWith(
        fontFeatures: _tabular,
        fontWeight: FontWeight.w600,
      );

  static TextStyle moneyLarge(TextTheme theme) =>
      (theme.headlineMedium ?? const TextStyle()).copyWith(
        fontFeatures: _tabular,
        fontWeight: FontWeight.w700,
      );
}
