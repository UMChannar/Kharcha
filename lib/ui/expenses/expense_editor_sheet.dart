import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/expenses/expense_editor_view_model.dart';
import 'package:kharcha/ui/expenses/widgets/category_picker.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class ExpenseEditorSheet extends StatefulWidget {
  const ExpenseEditorSheet({super.key, this.existing});

  final Expense? existing;

  static Future<void> show(BuildContext context, {Expense? existing}) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ExpenseEditorSheet(existing: existing),
    );
  }

  @override
  State<ExpenseEditorSheet> createState() => _ExpenseEditorSheetState();
}

class _ExpenseEditorSheetState extends State<ExpenseEditorSheet> {
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final paisa = widget.existing?.amountPaisa;
    _amountController = TextEditingController(
      text: MoneyFormatter.formatPlain(paisa),
    );
    _noteController = TextEditingController(text: widget.existing?.note ?? '');
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(ExpenseEditorViewModel vm) async {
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

  Future<void> _save(ExpenseEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    if (await vm.save()) {
      navigator.pop();
    }
  }

  Future<void> _delete(ExpenseEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    final ok = await showConfirmDialog(
      context,
      title: 'Delete expense?',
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
      create: (context) => ExpenseEditorViewModel(
        expenseRepo: context.read<ExpenseRepository>(),
        categoryRepo: context.read<CategoryRepository>(),
        clock: context.read<Clock>(),
        existing: widget.existing,
      ),
      builder: (context, _) =>
          _build(context, context.watch<ExpenseEditorViewModel>()),
    );
  }

  Widget _build(BuildContext context, ExpenseEditorViewModel vm) {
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
                    vm.isEditing ? 'Edit expense' : 'Add expense',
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
            const SizedBox(height: AppSpacing.l),
            CategoryPicker(
              categories: vm.categories,
              selectedId: vm.categoryId,
              onSelected: vm.setCategory,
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
