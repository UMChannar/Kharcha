import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/month_switcher.dart';
import 'package:kharcha/ui/investments/valuation_editor_view_model.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class ValuationEditorDialog extends StatefulWidget {
  const ValuationEditorDialog({super.key, required this.month});

  final YearMonth month;

  static Future<void> show(BuildContext context, {required YearMonth month}) {
    return showDialog<void>(
      context: context,
      builder: (_) => ValuationEditorDialog(month: month),
    );
  }

  @override
  State<ValuationEditorDialog> createState() => _ValuationEditorDialogState();
}

class _ValuationEditorDialogState extends State<ValuationEditorDialog> {
  final TextEditingController _amountController = TextEditingController();
  YearMonth? _filledFor;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _fillOnce(ValuationEditorViewModel vm) {
    if (!vm.isLoaded || _filledFor == vm.month) {
      return;
    }
    _filledFor = vm.month;
    final paisa = vm.existingPaisa;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _amountController.text = MoneyFormatter.formatPlain(paisa);
      }
    });
  }

  Future<void> _finish(Future<bool> Function() action) async {
    final navigator = Navigator.of(context);
    if (await action()) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ValuationEditorViewModel(
        investments: context.read<InvestmentRepository>(),
        clock: context.read<Clock>(),
        initialMonth: widget.month,
      ),
      builder: (context, _) =>
          _build(context, context.watch<ValuationEditorViewModel>()),
    );
  }

  Widget _build(BuildContext context, ValuationEditorViewModel vm) {
    _fillOnce(vm);
    return AlertDialog(
      title: const Text('Portfolio value'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MonthSwitcher(
              value: vm.month,
              max: vm.maxMonth,
              onChanged: vm.setMonth,
            ),
            const SizedBox(height: AppSpacing.m),
            AmountInputField(
              controller: _amountController,
              autofocus: true,
              label: 'Portfolio value',
              allowZero: true,
              onChanged: vm.setAmount,
            ),
            if (vm.errorMessage != null) ...[
              const SizedBox(height: AppSpacing.m),
              ErrorBanner(message: vm.errorMessage!),
            ],
          ],
        ),
      ),
      actions: [
        if (vm.existingPaisa != null)
          TextButton(
            onPressed: vm.isSaving ? null : () => _finish(vm.clear),
            child: const Text('Clear value'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: vm.canSave ? () => _finish(vm.save) : null,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
