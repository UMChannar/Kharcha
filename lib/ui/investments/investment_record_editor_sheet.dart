import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/investment_record_kind.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/investments/investment_record_editor_view_model.dart';
import 'package:kharcha/ui/investments/widgets/holding_picker.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class InvestmentRecordEditorSheet extends StatefulWidget {
  const InvestmentRecordEditorSheet({
    super.key,
    required this.kind,
    this.recordId,
    this.initialHoldingId,
  });

  final InvestmentRecordKind kind;
  final int? recordId;
  final int? initialHoldingId;

  static Future<void> show(
    BuildContext context, {
    required InvestmentRecordKind kind,
    int? recordId,
    int? initialHoldingId,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => InvestmentRecordEditorSheet(
        kind: kind,
        recordId: recordId,
        initialHoldingId: initialHoldingId,
      ),
    );
  }

  @override
  State<InvestmentRecordEditorSheet> createState() =>
      _InvestmentRecordEditorSheetState();
}

class _InvestmentRecordEditorSheetState
    extends State<InvestmentRecordEditorSheet> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _fillOnce(InvestmentRecordEditorViewModel vm) {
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

  Future<void> _pickDate(InvestmentRecordEditorViewModel vm) async {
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

  Future<void> _save(InvestmentRecordEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    if (await vm.save()) {
      navigator.pop();
    }
  }

  Future<void> _delete(InvestmentRecordEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    final ok = await showConfirmDialog(
      context,
      title: 'Delete record?',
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
      create: (context) => InvestmentRecordEditorViewModel(
        investments: context.read<InvestmentRepository>(),
        clock: context.read<Clock>(),
        kind: widget.kind,
        recordId: widget.recordId,
        initialHoldingId: widget.initialHoldingId,
      ),
      builder: (context, _) =>
          _build(context, context.watch<InvestmentRecordEditorViewModel>()),
    );
  }

  Widget _build(BuildContext context, InvestmentRecordEditorViewModel vm) {
    _fillOnce(vm);
    final title = widget.kind == InvestmentRecordKind.contribution
        ? 'Contribution'
        : 'Dividend (net)';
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
                    title,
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
            if (vm.isLoaded && vm.holdings.isEmpty)
              const EmptyState(
                icon: Icons.trending_up,
                message: 'Add a holding first',
              )
            else ...[
              HoldingPicker(
                holdings: vm.holdings,
                value: vm.holdingId,
                onChanged: vm.setHolding,
              ),
              const SizedBox(height: AppSpacing.l),
              AmountInputField(
                controller: _amountController,
                autofocus: true,
                onChanged: vm.setAmount,
              ),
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
            ],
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
