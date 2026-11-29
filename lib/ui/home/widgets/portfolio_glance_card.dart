import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class PortfolioGlanceCard extends StatelessWidget {
  const PortfolioGlanceCard({super.key, required this.summary});

  final PortfolioSummary summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final month = summary.latestValuationMonth;
    final value = summary.latestValuePaisa;
    final profitLoss = summary.latestProfitLossPaisa;
    final hasValue = month != null && value != null && profitLoss != null;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Portfolio', style: textTheme.labelLarge),
          const SizedBox(height: AppSpacing.s),
          MoneyText(
            paisa: hasValue ? value : summary.totalInvestedPaisa,
            size: MoneyTextSize.large,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (hasValue)
            Row(
              children: [
                MoneyText(paisa: profitLoss, colorBySign: true),
                const SizedBox(width: AppSpacing.s),
                Text(
                  'as of ${DateFormat('MMM yyyy').format(month.start)}',
                  style: textTheme.bodySmall,
                ),
              ],
            )
          else
            Text('Invested · No value yet', style: textTheme.bodySmall),
        ],
      ),
    );
  }
}
