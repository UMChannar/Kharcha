import 'package:flutter/material.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/year_end_summary.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class YearEndSummaryCard extends StatelessWidget {
  const YearEndSummaryCard({super.key, required this.summary});

  final YearEndSummary summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final profitLoss = summary.decProfitLossPaisa;

    Widget line(String label, Widget value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            Flexible(child: Text(label, style: textTheme.bodyMedium)),
            const SizedBox(width: AppSpacing.s),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: value,
              ),
            ),
          ],
        ),
      );
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Year-end summary', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.s),
          line('SIP total', MoneyText(paisa: summary.sipTotalPaisa)),
          line('Total invested', MoneyText(paisa: summary.totalInvestedPaisa)),
          line(
            'December profit / loss',
            profitLoss == null
                ? const Text(PercentFormatter.blank)
                : MoneyText(paisa: profitLoss, colorBySign: true),
          ),
          line(
            'December return',
            Text(
              PercentFormatter.format(summary.decReturnFraction, signed: true),
            ),
          ),
          line('Dividends', MoneyText(paisa: summary.dividendsPaisa)),
        ],
      ),
    );
  }
}
