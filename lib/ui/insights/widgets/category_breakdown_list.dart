import 'package:flutter/material.dart';
import 'package:kharcha/domain/models/category_total.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class CategoryBreakdownList extends StatelessWidget {
  const CategoryBreakdownList({super.key, required this.items});

  final List<CategoryTotal> items;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        AppCard(
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                LabeledProgressBar(
                  label:
                      '${items[i].category.name} (${(items[i].share * 100).round()}%)',
                  paisa: items[i].totalPaisa,
                  fraction: items[i].share,
                  color: colors.categoryColor(items[i].category.paletteIndex),
                ),
                if (i < items.length - 1) const SizedBox(height: AppSpacing.l),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
