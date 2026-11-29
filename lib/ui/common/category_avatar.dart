import 'package:flutter/material.dart';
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
    return CircleAvatar(
      radius: radius,
      backgroundColor: colors.categoryColor(paletteIndex),
      child: Icon(
        CategoryIcons.of(iconKey),
        size: radius,
        color: Theme.of(context).colorScheme.surface,
      ),
    );
  }
}
