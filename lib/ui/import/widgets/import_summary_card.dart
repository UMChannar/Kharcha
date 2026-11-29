import 'package:flutter/material.dart';
import 'package:kharcha/domain/models/import_plan.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class ImportSummaryCard extends StatelessWidget {
  const ImportSummaryCard({
    super.key,
    required this.plan,
    required this.sheetsRead,
  });

  final ImportPlan plan;
  final List<String> sheetsRead;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total invested', style: textTheme.labelLarge),
          const SizedBox(height: AppSpacing.s),
          MoneyText(paisa: plan.totalInvestedPaisa, size: MoneyTextSize.large),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              Text('Dividends received', style: textTheme.bodyMedium),
              const Spacer(),
              MoneyText(paisa: plan.totalDividendsPaisa),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          Text('${plan.holdings.length} holdings', style: textTheme.bodyMedium),
          Text(
            '${plan.valuationsToWrite.length} month-end values',
            style: textTheme.bodyMedium,
          ),
          if (plan.valuationsKept.isNotEmpty)
            Text(
              '${plan.valuationsKept.length} months kept '
              '(already in the app)',
              style: textTheme.bodyMedium,
            ),
          if (sheetsRead.isNotEmpty)
            Text(
              'Sheets read: ${sheetsRead.join(', ')}',
              style: textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}
