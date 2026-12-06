import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/ui/common/hero_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class PortfolioSummaryCard extends StatelessWidget {
  const PortfolioSummaryCard({super.key, required this.summary});

  final PortfolioSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.extension<KharchaColors>()!;
    final onHero = colors.heroOnSurface;
    final onHeroMuted = onHero.withValues(alpha: 0.78);
    final month = summary.latestValuationMonth;
    final value = summary.latestValuePaisa;
    final profitLoss = summary.latestProfitLossPaisa;
    final hasValue = month != null && value != null && profitLoss != null;
    final returnPct = hasValue && summary.totalInvestedPaisa > 0
        ? profitLoss / summary.totalInvestedPaisa
        : null;

    return HeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  hasValue
                      ? 'Portfolio Value (${DateFormat('MMM yyyy').format(month.start)})'
                      : 'Total Invested',
                  style: textTheme.labelMedium?.copyWith(color: onHeroMuted),
                ),
              ),
              if (returnPct != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: (returnPct >= 0 ? colors.positive : colors.negative)
                        .withValues(alpha: 0.25),
                    borderRadius: AppRadii.large,
                  ),
                  child: Text(
                    '${returnPct >= 0 ? '+' : ''}'
                    '${PercentFormatter.format(returnPct, decimals: 1)}',
                    style: textTheme.labelSmall?.copyWith(
                      color: onHero,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: MoneyText(
              paisa: hasValue ? value : summary.totalInvestedPaisa,
              size: MoneyTextSize.hero,
              color: onHero,
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Divider(color: onHero.withValues(alpha: 0.16)),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              Expanded(
                child: _footerMetric(
                  context,
                  label: 'Invested',
                  muted: onHeroMuted,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: MoneyText(
                      paisa: summary.totalInvestedPaisa,
                      color: onHero,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: _footerMetric(
                  context,
                  label: 'Profit / Loss',
                  muted: onHeroMuted,
                  child: hasValue
                      ? FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: MoneyText(
                            paisa: profitLoss,
                            colorBySign: true,
                            color: profitLoss >= 0
                                ? colors.positive
                                : colors.negative,
                          ),
                        )
                      : Text(
                          '—',
                          style: textTheme.titleSmall?.copyWith(
                            color: onHeroMuted,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: _footerMetric(
                  context,
                  label: 'Yield on Cost',
                  muted: onHeroMuted,
                  child: Text(
                    PercentFormatter.format(summary.dividendYieldOnCost),
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerMetric(
    BuildContext context, {
    required String label,
    required Color muted,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: muted),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        child,
      ],
    );
  }
}
