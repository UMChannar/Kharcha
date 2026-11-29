import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class PortfolioSummaryCard extends StatelessWidget {
  const PortfolioSummaryCard({super.key, required this.summary});

  final PortfolioSummary summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final largest = summary.largest;
    final month = summary.latestValuationMonth;
    final value = summary.latestValuePaisa;
    final profitLoss = summary.latestProfitLossPaisa;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total invested', style: textTheme.labelLarge),
          const SizedBox(height: AppSpacing.s),
          MoneyText(
            paisa: summary.totalInvestedPaisa,
            size: MoneyTextSize.large,
          ),
          const SizedBox(height: AppSpacing.m),
          if (month == null || value == null || profitLoss == null)
            Text('No value yet', style: textTheme.bodyMedium)
          else ...[
            Text(
              'Value as of ${DateFormat('MMM yyyy').format(month.start)}',
              style: textTheme.labelLarge,
            ),
            const SizedBox(height: AppSpacing.xs),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MoneyText(paisa: value),
                  const SizedBox(width: AppSpacing.m),
                  MoneyText(paisa: profitLoss, colorBySign: true),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.m),
          Text(
            'Holdings: ${summary.holdingCount}',
            style: textTheme.bodyMedium,
          ),
          if (largest != null)
            Text(
              'Largest: ${largest.holding.name} '
              '(${PercentFormatter.format(largest.share, decimals: 1)})',
              style: textTheme.bodyMedium,
            ),
          const SizedBox(height: AppSpacing.s),
          Row(
            children: [
              Text('Dividends: ', style: textTheme.bodyMedium),
              MoneyText(paisa: summary.totalDividendsPaisa),
            ],
          ),
          Text(
            'Yield on cost: '
            '${PercentFormatter.format(summary.dividendYieldOnCost)}',
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
