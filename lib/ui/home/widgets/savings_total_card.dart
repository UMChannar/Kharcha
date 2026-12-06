import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class SavingsTotalCard extends StatelessWidget {
  const SavingsTotalCard({
    super.key,
    required this.totalPaisa,
    this.potCount,
    this.onTap,
  });

  final int totalPaisa;
  final int? potCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final subtitle = potCount == null
        ? 'Savings pots'
        : potCount == 1
        ? '1 active pot'
        : '$potCount active pots';
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Saved',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: MoneyText(paisa: totalPaisa),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.positive,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
