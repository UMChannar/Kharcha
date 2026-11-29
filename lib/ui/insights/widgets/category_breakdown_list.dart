import 'package:flutter/material.dart';
import 'package:kharcha/domain/models/category_total.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class CategoryBreakdownList extends StatelessWidget {
  const CategoryBreakdownList({super.key, required this.items});

  final List<CategoryTotal> items;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.l),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.l),
      itemBuilder: (context, i) {
        final item = items[i];
        return LabeledProgressBar(
          label: '${item.category.name} (${(item.share * 100).round()}%)',
          paisa: item.totalPaisa,
          fraction: item.share,
          color: colors.categoryColor(item.category.paletteIndex),
        );
      },
    );
  }
}
