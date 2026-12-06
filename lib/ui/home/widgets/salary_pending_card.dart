import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class SalaryPendingCard extends StatelessWidget {
  const SalaryPendingCard({
    super.key,
    required this.month,
    required this.onReview,
  });

  final YearMonth month;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final label = DateFormat('MMMM yyyy').format(month.start);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: AppRadii.medium,
        border: Border.all(color: colors.warning.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colors.warning.withValues(alpha: 0.18),
                borderRadius: AppRadii.small,
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.account_balance_wallet_outlined,
                size: 20,
                color: colors.warning,
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Text(
                'Salary for $label not recorded',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            FilledButton.tonal(
              onPressed: onReview,
              child: const Text('Review'),
            ),
          ],
        ),
      ),
    );
  }
}
