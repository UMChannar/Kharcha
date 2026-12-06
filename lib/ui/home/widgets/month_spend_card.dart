import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/ui/common/hero_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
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
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final onHero = colors.heroOnSurface;
    final onHeroMuted = onHero.withValues(alpha: 0.78);
    final hasBudget = spending != null && spent != null && left != null;
    final leftPct = hasBudget && spending > 0
        ? ((left / spending) * 100).round().clamp(0, 100)
        : null;

    return HeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  hasBudget ? 'Spending Money Left' : 'Spent This Month',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: onHeroMuted,
                  ),
                ),
              ),
              if (leftPct != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: onHero.withValues(alpha: 0.16),
                    borderRadius: AppRadii.large,
                  ),
                  child: Text(
                    '$leftPct% left',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: onHero,
                      fontWeight: FontWeight.w600,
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
              paisa: hasBudget ? left : totalPaisa,
              size: MoneyTextSize.hero,
              color: hasBudget && left < 0 ? colors.negative : onHero,
            ),
          ),
          if (hasBudget) ...[
            const SizedBox(height: AppSpacing.m),
            ClipRRect(
              borderRadius: AppRadii.small,
              child: LinearProgressIndicator(
                value: _usedFraction(spending, spent),
                minHeight: 6,
                backgroundColor: onHero.withValues(alpha: 0.2),
                color: spent > spending
                    ? colors.negative
                    : onHero.withValues(alpha: 0.9),
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Spent: ${MoneyFormatter.format(spent)}',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: onHeroMuted,
                    ),
                  ),
                ),
                Text(
                  'Budget: ${MoneyFormatter.format(spending)}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: onHeroMuted,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
