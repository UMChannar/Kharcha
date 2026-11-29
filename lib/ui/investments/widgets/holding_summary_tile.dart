import 'package:flutter/material.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/holding_summary_row.dart';
import 'package:kharcha/ui/common/money_text.dart';

class HoldingSummaryTile extends StatelessWidget {
  const HoldingSummaryTile({super.key, required this.row, required this.onTap});

  final HoldingSummaryRow row;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final holding = row.holding;
    final subtitle = [
      holding.category.label,
      if (holding.archived) 'Archived',
    ].join(' · ');
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(holding.name),
      subtitle: Text(subtitle),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MoneyText(paisa: row.investedPaisa),
          Text(
            PercentFormatter.format(row.share, decimals: 1),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
