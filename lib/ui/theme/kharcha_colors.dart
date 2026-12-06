import 'package:flutter/material.dart';
import 'package:kharcha/ui/theme/app_colors.dart';

@immutable
class KharchaColors extends ThemeExtension<KharchaColors> {
  const KharchaColors({
    required this.positive,
    required this.negative,
    required this.warning,
    required this.gold,
    required this.surfaceBorder,
    required this.surfaceAlt,
    required this.heroStart,
    required this.heroEnd,
    required this.heroOnSurface,
    required this.categoryPalette,
  });

  final Color positive;
  final Color negative;
  final Color warning;
  final Color gold;
  final Color surfaceBorder;
  final Color surfaceAlt;
  final Color heroStart;
  final Color heroEnd;
  final Color heroOnSurface;
  final List<Color> categoryPalette;

  static const KharchaColors light = KharchaColors(
    positive: AppColors.positive,
    negative: AppColors.negative,
    warning: AppColors.warning,
    gold: AppColors.gold,
    surfaceBorder: AppColors.borderLight,
    surfaceAlt: AppColors.surfaceAltLight,
    heroStart: AppColors.heroStartLight,
    heroEnd: AppColors.heroEndLight,
    heroOnSurface: AppColors.heroOnSurface,
    categoryPalette: AppColors.categoryPalette,
  );

  static const KharchaColors dark = KharchaColors(
    positive: AppColors.positiveDark,
    negative: AppColors.negativeDark,
    warning: AppColors.warningDark,
    gold: AppColors.goldDark,
    surfaceBorder: AppColors.borderDark,
    surfaceAlt: AppColors.surfaceAltDark,
    heroStart: AppColors.heroStartDark,
    heroEnd: AppColors.heroEndDark,
    heroOnSurface: AppColors.heroOnSurface,
    categoryPalette: AppColors.categoryPalette,
  );

  Color categoryColor(int index) =>
      categoryPalette[index % categoryPalette.length];

  @override
  KharchaColors copyWith({
    Color? positive,
    Color? negative,
    Color? warning,
    Color? gold,
    Color? surfaceBorder,
    Color? surfaceAlt,
    Color? heroStart,
    Color? heroEnd,
    Color? heroOnSurface,
    List<Color>? categoryPalette,
  }) {
    return KharchaColors(
      positive: positive ?? this.positive,
      negative: negative ?? this.negative,
      warning: warning ?? this.warning,
      gold: gold ?? this.gold,
      surfaceBorder: surfaceBorder ?? this.surfaceBorder,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      heroStart: heroStart ?? this.heroStart,
      heroEnd: heroEnd ?? this.heroEnd,
      heroOnSurface: heroOnSurface ?? this.heroOnSurface,
      categoryPalette: categoryPalette ?? this.categoryPalette,
    );
  }

  @override
  KharchaColors lerp(ThemeExtension<KharchaColors>? other, double t) {
    if (other is! KharchaColors) {
      return this;
    }
    return KharchaColors(
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      surfaceBorder: Color.lerp(surfaceBorder, other.surfaceBorder, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      heroStart: Color.lerp(heroStart, other.heroStart, t)!,
      heroEnd: Color.lerp(heroEnd, other.heroEnd, t)!,
      heroOnSurface: Color.lerp(heroOnSurface, other.heroOnSurface, t)!,
      categoryPalette: categoryPalette,
    );
  }
}
