import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/savings/savings_entry_editor_view_model.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class SavingsEntryEditorSheet extends StatefulWidget {
  const SavingsEntryEditorSheet({
    super.key,
    required this.accountId,
    required this.kind,
    this.entryId,
  });

  final int accountId;
  final SavingsEntryKind kind;
  final int? entryId;

  static Future<void> show(
    BuildContext context, {
    required int accountId,
    required SavingsEntryKind kind,
    int? entryId,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => SavingsEntryEditorSheet(
        accountId: accountId,
        kind: kind,
        entryId: entryId,
      ),
    );
  }

  @override
  State<SavingsEntryEditorSheet> createState() =>
      _SavingsEntryEditorSheetState();
}

class _SavingsEntryEditorSheetState extends State<SavingsEntryEditorSheet> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _fillOnce(SavingsEntryEditorViewModel vm) {
    if (_filled || !vm.isLoaded) {
      return;
    }
    _filled = true;
    if (vm.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _amountController.text = MoneyFormatter.formatPlain(vm.amountPaisa);
        _noteController.text = vm.note;
      });
    }
  }

  Future<void> _pickDate(SavingsEntryEditorViewModel vm) async {
    final today = context.read<Clock>().today();
    final picked = await showDatePicker(
      context: context,
      initialDate: vm.date.isAfter(today) ? today : vm.date,
      firstDate: DateTime(2000),
      lastDate: today,
    );
    if (picked != null) {
      vm.setDate(picked);
    }
  }

  Future<void> _save(SavingsEntryEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    if (await vm.save()) {
      navigator.pop();
    }
  }

  Future<void> _delete(SavingsEntryEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    final ok = await showConfirmDialog(
      context,
      title: 'Delete entry?',
      message: 'This cannot be undone.',
      confirmLabel: 'Delete',
    );
    if (ok && await vm.delete()) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SavingsEntryEditorViewModel(
        savings: context.read<SavingsRepository>(),
        clock: context.read<Clock>(),
        accountId: widget.accountId,
        kind: widget.kind,
        entryId: widget.entryId,
      ),
      builder: (context, _) =>
          _build(context, context.watch<SavingsEntryEditorViewModel>()),
    );
  }

  Widget _build(BuildContext context, SavingsEntryEditorViewModel vm) {
    _fillOnce(vm);
    final isDeposit = widget.kind == SavingsEntryKind.deposit;
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.l,
        right: AppSpacing.l,
        top: AppSpacing.l,
        bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.l,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    isDeposit ? 'Deposit' : 'Withdraw',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                if (vm.isEditing)
                  IconButton(
                    tooltip: 'Delete',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _delete(vm),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            AmountInputField(
              controller: _amountController,
              autofocus: true,
              onChanged: vm.setAmount,
            ),
            if (!isDeposit && vm.isLoaded) ...[
              const SizedBox(height: AppSpacing.s),
              Text(
                'Available: ${MoneyFormatter.format(vm.availablePaisa)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: AppSpacing.l),
            TextField(
              controller: _noteController,
              maxLength: 200,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
              onChanged: vm.setNote,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today),
              title: Text(DateFormat('EEE, d MMM yyyy').format(vm.date)),
              onTap: () => _pickDate(vm),
            ),
            if (vm.errorMessage != null) ...[
              ErrorBanner(message: vm.errorMessage!),
              const SizedBox(height: AppSpacing.m),
            ],
            PrimaryButton(
              label: 'Save',
              isBusy: vm.isSaving,
              onPressed: vm.canSave ? () => _save(vm) : null,
            ),
          ],
        ),
      ),
    );
  }
}
