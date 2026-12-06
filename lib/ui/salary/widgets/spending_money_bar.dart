import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class SpendingMoneyBar extends StatelessWidget {
  const SpendingMoneyBar({
    super.key,
    required this.salaryPaisa,
    required this.allocatedPaisa,
  });

  final int? salaryPaisa;
  final int allocatedPaisa;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final salary = salaryPaisa ?? 0;
    final isOver = allocatedPaisa > salary;
    final fraction = salary > 0 ? allocatedPaisa / salary : 0.0;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Spending money',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              MoneyText(
                paisa: salary - allocatedPaisa,
                size: MoneyTextSize.large,
                colorBySign: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          LabeledProgressBar(
            label: 'Allocated',
            paisa: allocatedPaisa,
            fraction: fraction.clamp(0.0, 1.0),
            color: isOver ? colors.negative : theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
