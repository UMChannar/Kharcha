import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/investment_record_kind.dart';
import 'package:kharcha/ui/investments/investment_record_editor_sheet.dart';
import 'package:kharcha/ui/investments/valuation_editor_dialog.dart';
import 'package:kharcha/ui/investments/widgets/invest_add_action.dart';
import 'package:provider/provider.dart';

class InvestAddActionsSheet extends StatelessWidget {
  const InvestAddActionsSheet({super.key});

  /// Shows the chooser, then opens the chosen editor from [context].
  static Future<void> show(BuildContext context) async {
    final action = await showModalBottomSheet<InvestAddAction>(
      context: context,
      useSafeArea: true,
      builder: (_) => const InvestAddActionsSheet(),
    );
    if (action == null || !context.mounted) {
      return;
    }
    switch (action) {
      case InvestAddAction.contribution:
        await InvestmentRecordEditorSheet.show(
          context,
          kind: InvestmentRecordKind.contribution,
        );
      case InvestAddAction.dividend:
        await InvestmentRecordEditorSheet.show(
          context,
          kind: InvestmentRecordKind.dividend,
        );
      case InvestAddAction.monthValue:
        await ValuationEditorDialog.show(
          context,
          month: YearMonth.fromDate(context.read<Clock>().today()),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.add_chart),
          title: const Text('Add contribution'),
          onTap: () => Navigator.of(context).pop(InvestAddAction.contribution),
        ),
        ListTile(
          leading: const Icon(Icons.payments_outlined),
          title: const Text('Add dividend'),
          onTap: () => Navigator.of(context).pop(InvestAddAction.dividend),
        ),
        ListTile(
          leading: const Icon(Icons.show_chart),
          title: const Text('Set month value'),
          onTap: () => Navigator.of(context).pop(InvestAddAction.monthValue),
        ),
      ],
    );
  }
}
