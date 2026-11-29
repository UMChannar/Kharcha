import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/domain/models/performance_month_row.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/investments/valuation_editor_dialog.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class PerformanceMonthCard extends StatelessWidget {
  const PerformanceMonthCard({
    super.key,
    required this.row,
    required this.editable,
  });

  final PerformanceMonthRow row;
  final bool editable;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final value = row.valuePaisa;
    final profitLoss = row.profitLossPaisa;

    Widget line(String label, Widget child) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            Flexible(child: Text(label, style: textTheme.bodyMedium)),
            const SizedBox(width: AppSpacing.s),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: child,
              ),
            ),
          ],
        ),
      );
    }

    final valueWidget = value == null
        ? Text(editable ? 'Set value' : PercentFormatter.blank)
        : MoneyText(paisa: value);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('MMMM').format(row.month.start),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.s),
          line('SIP added', MoneyText(paisa: row.sipAddedPaisa)),
          line('Total invested', MoneyText(paisa: row.totalInvestedPaisa)),
          line(
            'Portfolio value',
            editable
                ? InkWell(
                    onTap: () =>
                        ValuationEditorDialog.show(context, month: row.month),
                    child: valueWidget,
                  )
                : valueWidget,
          ),
          line(
            'Profit / loss',
            profitLoss == null
                ? const Text(PercentFormatter.blank)
                : MoneyText(paisa: profitLoss, colorBySign: true),
          ),
          line(
            'Return',
            Text(PercentFormatter.format(row.returnFraction, signed: true)),
          ),
          line('Dividends', MoneyText(paisa: row.dividendsPaisa)),
        ],
      ),
    );
  }
}
