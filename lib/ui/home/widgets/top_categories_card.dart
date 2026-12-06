import 'package:flutter/material.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/category_total.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/app_text_styles.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class TopCategoriesCard extends StatelessWidget {
  const TopCategoriesCard({
    super.key,
    required this.items,
    this.onOpenInsights,
  });

  final List<CategoryTotal> items;
  final VoidCallback? onOpenInsights;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final totalDisplayed = items.fold<int>(0, (s, i) => s + i.totalPaisa);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'TOP CATEGORIES',
                  style: AppTextStyles.sectionLabel(
                    theme.textTheme,
                    theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (onOpenInsights != null)
                GestureDetector(
                  onTap: onOpenInsights,
                  child: Text(
                    'Insights',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          if (totalDisplayed > 0) ...[
            ClipRRect(
              borderRadius: AppRadii.small,
              child: SizedBox(
                height: 8,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) const SizedBox(width: 2),
                      Expanded(
                        flex: items[i].totalPaisa.clamp(1, totalDisplayed),
                        child: ColoredBox(
                          color: colors.categoryColor(
                            items[i].category.paletteIndex,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
          ],
          for (var i = 0; i < items.length; i++) ...[
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: colors.categoryColor(items[i].category.paletteIndex),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.s),
                Expanded(
                  child: Text(
                    items[i].category.name,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                MoneyText(paisa: items[i].totalPaisa),
                const SizedBox(width: AppSpacing.s),
                Text(
                  PercentFormatter.format(items[i].share, decimals: 0),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (i < items.length - 1) const SizedBox(height: AppSpacing.s),
          ],
        ],
      ),
    );
  }
}
