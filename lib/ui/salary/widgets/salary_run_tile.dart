import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/domain/models/salary_run_summary.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class SalaryRunTile extends StatelessWidget {
  const SalaryRunTile({super.key, required this.summary});

  final SalaryRunSummary summary;

  Widget _row(String label, int paisa, {bool colorBySign = false}) => Row(
    children: [
      Expanded(child: Text(label)),
      MoneyText(paisa: paisa, colorBySign: colorBySign),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final salary = summary.run.salaryPaisa;
    final spending = summary.spendingMoneyPaisa;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('MMMM yyyy').format(summary.month.start),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.s),
          if (summary.isConfirmed && salary != null && spending != null) ...[
            _row('Salary', salary),
            _row('Allocated', summary.allocatedPaisa),
            _row('Spending money', spending, colorBySign: true),
          ] else
            Text('Skipped', style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
