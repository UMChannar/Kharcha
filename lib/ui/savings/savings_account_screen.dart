import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/savings/savings_account_editor_dialog.dart';
import 'package:kharcha/ui/savings/savings_account_view_model.dart';
import 'package:kharcha/ui/savings/savings_entry_editor_sheet.dart';
import 'package:kharcha/ui/savings/widgets/savings_entry_tile.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

enum _PotMenuAction { rename, remove }

class SavingsAccountScreen extends StatefulWidget {
  const SavingsAccountScreen({super.key, required this.accountId});

  final int accountId;

  @override
  State<SavingsAccountScreen> createState() => _SavingsAccountScreenState();
}

class _SavingsAccountScreenState extends State<SavingsAccountScreen> {
  bool _popScheduled = false;

  void _popWhenGone(SavingsAccountViewModel vm) {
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
    SavingsAccountViewModel vm,
    _PotMenuAction action,
  ) async {
    switch (action) {
      case _PotMenuAction.rename:
        final name = await SavingsAccountEditorDialog.show(
          context,
          initialName: vm.account?.account.name,
        );
        if (name != null) {
          await vm.rename(name);
        }
      case _PotMenuAction.remove:
        final ok = await showConfirmDialog(
          context,
          title: 'Remove pot?',
          message: 'Pots with history are archived and hidden, not deleted.',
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
      create: (context) => SavingsAccountViewModel(
        savings: context.read<SavingsRepository>(),
        accountId: widget.accountId,
      ),
      builder: (context, _) =>
          _build(context, context.watch<SavingsAccountViewModel>()),
    );
  }

  Widget _build(BuildContext context, SavingsAccountViewModel vm) {
    _popWhenGone(vm);
    final pot = vm.account;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(pot?.account.name ?? ''),
        actions: [
          if (pot != null)
            PopupMenuButton<_PotMenuAction>(
              onSelected: (action) => _onMenu(vm, action),
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: _PotMenuAction.rename,
                  child: Text('Rename'),
                ),
                if (!pot.account.isDefault)
                  const PopupMenuItem(
                    value: _PotMenuAction.remove,
                    child: Text('Remove'),
                  ),
              ],
            ),
        ],
      ),
      body: vm.isLoading || pot == null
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
                      Text('Balance', style: textTheme.labelLarge),
                      const SizedBox(height: AppSpacing.s),
                      MoneyText(
                        paisa: pot.balancePaisa,
                        size: MoneyTextSize.large,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.m),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () => SavingsEntryEditorSheet.show(
                          context,
                          accountId: pot.account.id,
                          kind: SavingsEntryKind.deposit,
                        ),
                        child: const Text('Deposit'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.m),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: pot.balancePaisa > 0
                            ? () => SavingsEntryEditorSheet.show(
                                context,
                                accountId: pot.account.id,
                                kind: SavingsEntryKind.withdrawal,
                              )
                            : null,
                        child: const Text('Withdraw'),
                      ),
                    ),
                  ],
                ),
                if (vm.entriesByMonth.isEmpty)
                  const SizedBox(
                    height: 200,
                    child: EmptyState(
                      icon: Icons.savings_outlined,
                      message: 'No deposits yet.',
                    ),
                  )
                else
                  for (final (month, entries) in vm.entriesByMonth) ...[
                    SectionHeader(
                      title: DateFormat('MMMM yyyy').format(month.start),
                    ),
                    for (final entry in entries)
                      SavingsEntryTile(
                        entry: entry,
                        onTap: () => SavingsEntryEditorSheet.show(
                          context,
                          accountId: pot.account.id,
                          kind: entry.kind,
                          entryId: entry.id,
                        ),
                      ),
                  ],
              ],
            ),
    );
  }
}
