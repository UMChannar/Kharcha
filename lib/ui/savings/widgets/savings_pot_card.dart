import 'package:flutter/material.dart';
import 'package:kharcha/domain/models/savings_account_balance.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class SavingsPotCard extends StatelessWidget {
  const SavingsPotCard({
    super.key,
    required this.pot,
    required this.onTap,
    this.totalSavedPaisa = 0,
    this.onDeposit,
    this.onWithdraw,
  });

  final SavingsAccountBalance pot;
  final int totalSavedPaisa;
  final VoidCallback onTap;
  final VoidCallback? onDeposit;
  final VoidCallback? onWithdraw;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final sharePct = totalSavedPaisa > 0
        ? ((pot.balancePaisa / totalSavedPaisa) * 100).round().clamp(0, 100)
        : null;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        pot.account.name,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (pot.account.isDefault) ...[
                      const SizedBox(width: AppSpacing.s),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: AppRadii.small,
                        ),
                        child: Text(
                          'Main',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (sharePct != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.positive.withValues(alpha: 0.14),
                    borderRadius: AppRadii.large,
                  ),
                  child: Text(
                    '$sharePct%',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.positive,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s),
          MoneyText(paisa: pot.balancePaisa, size: MoneyTextSize.large),
          if (onDeposit != null || onWithdraw != null) ...[
            const SizedBox(height: AppSpacing.m),
            Row(
              children: [
                if (onDeposit != null)
                  Expanded(
                    child: FilledButton(
                      onPressed: onDeposit,
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.positive.withValues(
                          alpha: 0.14,
                        ),
                        foregroundColor: colors.positive,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.s,
                        ),
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadii.small,
                        ),
                      ),
                      child: const Text('Deposit'),
                    ),
                  ),
                if (onDeposit != null && onWithdraw != null)
                  const SizedBox(width: AppSpacing.s),
                if (onWithdraw != null)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: pot.balancePaisa > 0 ? onWithdraw : null,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.s,
                        ),
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadii.small,
                        ),
                      ),
                      child: const Text('Withdraw'),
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
