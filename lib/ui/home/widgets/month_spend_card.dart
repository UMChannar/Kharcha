import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class MonthSpendCard extends StatelessWidget {
  const MonthSpendCard({
    super.key,
    required this.totalPaisa,
    this.spendingMoneyPaisa,
    this.discretionarySpentPaisa,
    this.leftPaisa,
  });

  final int totalPaisa;
  final int? spendingMoneyPaisa;
  final int? discretionarySpentPaisa;
  final int? leftPaisa;

  double _usedFraction(int spending, int spent) {
    if (spending > 0) {
      return (spent / spending).clamp(0.0, 1.0);
    }
    return spent > 0 ? 1.0 : 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final spending = spendingMoneyPaisa;
    final spent = discretionarySpentPaisa;
    final left = leftPaisa;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Spent this month', style: textTheme.labelLarge),
          const SizedBox(height: AppSpacing.s),
          MoneyText(paisa: totalPaisa, size: MoneyTextSize.large),
          if (spending != null && spent != null && left != null) ...[
            const SizedBox(height: AppSpacing.l),
            Text('Left of spending money', style: textTheme.labelLarge),
            const SizedBox(height: AppSpacing.s),
            MoneyText(
              paisa: left,
              size: MoneyTextSize.large,
              colorBySign: true,
            ),
            const SizedBox(height: AppSpacing.m),
            LabeledProgressBar(
              label: 'Spending money used',
              paisa: spent,
              fraction: _usedFraction(spending, spent),
              color: spent > spending
                  ? Theme.of(context).extension<KharchaColors>()!.negative
                  : Theme.of(context).colorScheme.primary,
            ),
          ],
        ],
      ),
    );
  }
}
