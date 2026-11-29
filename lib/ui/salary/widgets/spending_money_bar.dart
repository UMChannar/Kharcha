import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/common/money_text.dart';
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
    final colors = Theme.of(context).extension<KharchaColors>()!;
    final salary = salaryPaisa ?? 0;
    final isOver = allocatedPaisa > salary;
    final fraction = salary > 0 ? allocatedPaisa / salary : 0.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabeledProgressBar(
          label: 'Allocated',
          paisa: allocatedPaisa,
          fraction: fraction.clamp(0.0, 1.0),
          color: isOver
              ? colors.negative
              : Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: AppSpacing.m),
        Row(
          children: [
            const Expanded(child: Text('Spending money')),
            MoneyText(paisa: salary - allocatedPaisa, colorBySign: true),
          ],
        ),
      ],
    );
  }
}
