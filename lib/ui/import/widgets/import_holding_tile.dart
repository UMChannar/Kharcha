import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/import_holding_plan.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class ImportHoldingTile extends StatelessWidget {
  const ImportHoldingTile({
    super.key,
    required this.plan,
    required this.existing,
    required this.onTargetChanged,
  });

  final ImportHoldingPlan plan;
  final List<Holding> existing;
  final ValueChanged<int?> onTargetChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan.parsed.name, style: textTheme.titleSmall),
                    Text(
                      plan.parsed.category.label,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  MoneyText(paisa: plan.investedPaisa),
                  Text('Dividends ${_dividends()}', style: textTheme.bodySmall),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (plan.locked)
            Text(
              '→ ${plan.targetName}'
              '${plan.targetArchived ? ' (will be restored)' : ''}',
              style: textTheme.bodySmall,
            )
          else
            DropdownButton<int?>(
              isExpanded: true,
              value: _selected(),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('Create new holding'),
                ),
                for (final holding in existing)
                  DropdownMenuItem<int?>(
                    value: holding.id,
                    child: Text(
                      '${holding.name}${holding.archived ? ' (archived)' : ''}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: onTargetChanged,
            ),
        ],
      ),
    );
  }

  int? _selected() {
    final id = plan.targetHoldingId;
    return existing.any((h) => h.id == id) ? id : null;
  }

  String _dividends() => MoneyFormatter.format(plan.dividendsPaisa);
}
