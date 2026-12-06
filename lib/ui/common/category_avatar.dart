import 'package:flutter/material.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/category_icons.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({
    super.key,
    required this.iconKey,
    required this.paletteIndex,
    this.radius = 20,
  });

  final String iconKey;
  final int paletteIndex;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    final color = colors.categoryColor(paletteIndex);
    final size = radius * 2;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: AppRadii.small,
      ),
      alignment: Alignment.center,
      child: Icon(
        CategoryIcons.of(iconKey),
        size: radius,
        color: color,
      ),
    );
  }
}
