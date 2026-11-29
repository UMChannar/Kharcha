import 'package:flutter/material.dart';
import 'package:kharcha/domain/models/savings_account_balance.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class SavingsPotCard extends StatelessWidget {
  const SavingsPotCard({super.key, required this.pot, required this.onTap});

  final SavingsAccountBalance pot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pot.account.name, style: textTheme.titleMedium),
                if (pot.account.isDefault) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text('Main', style: textTheme.labelMedium),
                ],
              ],
            ),
          ),
          MoneyText(paisa: pot.balancePaisa),
        ],
      ),
    );
  }
}
