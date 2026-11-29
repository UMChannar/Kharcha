import 'package:flutter/material.dart';
import 'package:kharcha/ui/theme/app_colors.dart';

@immutable
class KharchaColors extends ThemeExtension<KharchaColors> {
  const KharchaColors({
    required this.positive,
    required this.negative,
    required this.warning,
    required this.categoryPalette,
  });

  final Color positive;
  final Color negative;
  final Color warning;
  final List<Color> categoryPalette;

  static const KharchaColors light = KharchaColors(
    positive: AppColors.positive,
    negative: AppColors.negative,
    warning: AppColors.warning,
    categoryPalette: AppColors.categoryPalette,
  );

  static const KharchaColors dark = KharchaColors(
    positive: AppColors.positiveDark,
    negative: AppColors.negativeDark,
    warning: AppColors.warningDark,
    categoryPalette: AppColors.categoryPalette,
  );

  Color categoryColor(int index) =>
      categoryPalette[index % categoryPalette.length];

  @override
  KharchaColors copyWith({
    Color? positive,
    Color? negative,
    Color? warning,
    List<Color>? categoryPalette,
  }) {
    return KharchaColors(
      positive: positive ?? this.positive,
      negative: negative ?? this.negative,
      warning: warning ?? this.warning,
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
      categoryPalette: categoryPalette,
    );
  }
}
