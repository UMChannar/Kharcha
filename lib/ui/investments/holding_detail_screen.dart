import 'package:flutter/material.dart';
import 'package:kharcha/core/format/percent_formatter.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/investment_record_kind.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/investments/holding_detail_view_model.dart';
import 'package:kharcha/ui/investments/holding_editor_dialog.dart';
import 'package:kharcha/ui/investments/investment_record_editor_sheet.dart';
import 'package:kharcha/ui/investments/widgets/investment_record_tile.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

enum _HoldingMenuAction { edit, remove }

class HoldingDetailScreen extends StatefulWidget {
  const HoldingDetailScreen({super.key, required this.holdingId});

  final int holdingId;

  @override
  State<HoldingDetailScreen> createState() => _HoldingDetailScreenState();
}

class _HoldingDetailScreenState extends State<HoldingDetailScreen> {
  bool _popScheduled = false;

  void _popWhenGone(HoldingDetailViewModel vm) {
    if (!vm.isGone || _popScheduled) {
      return;
    }
    _popScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  Future<void> _onMenu(
    HoldingDetailViewModel vm,
    _HoldingMenuAction action,
  ) async {
    switch (action) {
      case _HoldingMenuAction.edit:
        final input = await HoldingEditorDialog.show(
          context,
          existing: vm.holding,
        );
        if (input != null) {
          await vm.update(input);
        }
      case _HoldingMenuAction.remove:
        final ok = await showConfirmDialog(
          context,
          title: 'Remove holding?',
          message:
              'Holdings with records are archived and hidden, not deleted.',
          confirmLabel: 'Remove',
        );
        if (ok) {
          await vm.remove();
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HoldingDetailViewModel(
        investments: context.read<InvestmentRepository>(),
        holdingId: widget.holdingId,
      ),
      builder: (context, _) =>
          _build(context, context.watch<HoldingDetailViewModel>()),
    );
  }

  Widget _build(BuildContext context, HoldingDetailViewModel vm) {
    _popWhenGone(vm);
    final holding = vm.holding;
    final row = vm.summaryRow;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(holding?.name ?? ''),
        actions: [
          if (holding != null)
            PopupMenuButton<_HoldingMenuAction>(
              onSelected: (action) => _onMenu(vm, action),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: _HoldingMenuAction.edit,
                  child: Text('Edit'),
                ),
                PopupMenuItem(
                  value: _HoldingMenuAction.remove,
                  child: Text('Remove'),
                ),
              ],
            ),
        ],
      ),
      body: vm.isLoading || holding == null
          ? (vm.errorMessage != null
                ? ErrorBanner(message: vm.errorMessage!)
                : const LoadingView())
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                if (vm.errorMessage != null) ...[
                  ErrorBanner(message: vm.errorMessage!),
                  const SizedBox(height: AppSpacing.l),
                ],
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        holding.archived
                            ? '${holding.category.label} · Archived'
                            : holding.category.label,
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      MoneyText(
                        paisa: row?.investedPaisa ?? 0,
                        size: MoneyTextSize.large,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      Text(
                        'Share of portfolio: '
                        '${PercentFormatter.format(row?.share ?? 0, decimals: 1)}',
                        style: textTheme.bodyMedium,
                      ),
                      Row(
                        children: [
                          Text('Dividends: ', style: textTheme.bodyMedium),
                          MoneyText(paisa: row?.dividendsPaisa ?? 0),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!holding.archived) ...[
                  const SizedBox(height: AppSpacing.m),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () => InvestmentRecordEditorSheet.show(
                            context,
                            kind: InvestmentRecordKind.contribution,
                            initialHoldingId: holding.id,
                          ),
                          child: const Text('Add contribution'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.m),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => InvestmentRecordEditorSheet.show(
                            context,
                            kind: InvestmentRecordKind.dividend,
                            initialHoldingId: holding.id,
                          ),
                          child: const Text('Add dividend'),
                        ),
                      ),
                    ],
                  ),
                ],
                const SectionHeader(title: 'Contributions'),
                for (final c in vm.contributions)
                  InvestmentRecordTile(
                    date: c.contributedOn,
                    paisa: c.amountPaisa,
                    note: c.note,
                    source: c.source,
                    onTap: () => InvestmentRecordEditorSheet.show(
                      context,
                      kind: InvestmentRecordKind.contribution,
                      recordId: c.id,
                    ),
                  ),
                const SectionHeader(title: 'Dividends'),
                for (final d in vm.dividends)
                  InvestmentRecordTile(
                    date: d.receivedOn,
                    paisa: d.amountPaisa,
                    note: d.note,
                    source: d.source,
                    onTap: () => InvestmentRecordEditorSheet.show(
                      context,
                      kind: InvestmentRecordKind.dividend,
                      recordId: d.id,
                    ),
                  ),
              ],
            ),
    );
  }
}
