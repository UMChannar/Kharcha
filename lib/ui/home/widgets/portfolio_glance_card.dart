import 'package:flutter/material.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class PortfolioGlanceCard extends StatelessWidget {
  const PortfolioGlanceCard({
    super.key,
    required this.summary,
    this.onTap,
  });

  final PortfolioSummary summary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final month = summary.latestValuationMonth;
    final value = summary.latestValuePaisa;
    final profitLoss = summary.latestProfitLossPaisa;
    final hasValue = month != null && value != null && profitLoss != null;
    final returnPct = hasValue && summary.totalInvestedPaisa > 0
        ? profitLoss / summary.totalInvestedPaisa
        : null;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Portfolio',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: MoneyText(
              paisa: hasValue ? value : summary.totalInvestedPaisa,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (returnPct != null)
            Text(
              '${returnPct >= 0 ? '+' : ''}'
              '${PercentFormatter.format(returnPct, decimals: 1)} return',
              style: theme.textTheme.labelSmall?.copyWith(
                color: returnPct >= 0 ? colors.positive : colors.negative,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            Text(
              'No value yet',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}
