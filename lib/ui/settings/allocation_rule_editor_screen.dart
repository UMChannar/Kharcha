import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/settings/allocation_rule_editor_view_model.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class AllocationRuleEditorScreen extends StatefulWidget {
  const AllocationRuleEditorScreen({super.key, this.ruleId});

  final int? ruleId;

  @override
  State<AllocationRuleEditorScreen> createState() =>
      _AllocationRuleEditorScreenState();
}

class _AllocationRuleEditorScreenState
    extends State<AllocationRuleEditorScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _percentController = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _percentController.dispose();
    super.dispose();
  }

  void _fillOnce(AllocationRuleEditorViewModel vm) {
    if (_filled || !vm.isLoaded) {
      return;
    }
    _filled = true;
    if (vm.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _nameController.text = vm.name;
        _amountController.text = MoneyFormatter.formatPlain(vm.fixedPaisa);
        _percentController.text = vm.percentText;
      });
    }
  }

  Future<void> _save(AllocationRuleEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    if (await vm.save()) {
      navigator.pop();
    }
  }

  Future<void> _delete(AllocationRuleEditorViewModel vm) async {
    final navigator = Navigator.of(context);
    final ok = await showConfirmDialog(
      context,
      title: 'Delete rule?',
      message: 'Past salary records are not affected.',
      confirmLabel: 'Delete',
    );
    if (ok && await vm.delete()) {
      navigator.pop();
    }
  }

  IconData _kindIcon(AllocationKind kind) => switch (kind) {
    AllocationKind.bill => Icons.receipt_long,
    AllocationKind.savings => Icons.savings,
    AllocationKind.investment => Icons.trending_up,
  };

  String _emptyTargetsMessage(AllocationKind kind) => switch (kind) {
    AllocationKind.bill => 'Add a category in More first',
    AllocationKind.savings => 'Add a pot in Savings first',
    AllocationKind.investment => 'Add a holding in Invest first',
  };

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AllocationRuleEditorViewModel(
        rules: context.read<AllocationRuleRepository>(),
        ruleId: widget.ruleId,
      ),
      builder: (context, _) =>
          _build(context, context.watch<AllocationRuleEditorViewModel>()),
    );
  }

  Widget _build(BuildContext context, AllocationRuleEditorViewModel vm) {
    _fillOnce(vm);
    return Scaffold(
      appBar: AppBar(
        title: Text(vm.isEditing ? 'Edit rule' : 'New rule'),
        actions: [
          if (vm.isEditing)
            IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(vm),
            ),
        ],
      ),
      body: !vm.isLoaded
          ? const LoadingView()
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                TextField(
                  controller: _nameController,
                  maxLength: 40,
                  decoration: const InputDecoration(labelText: 'Name'),
                  onChanged: vm.setName,
                ),
                const SizedBox(height: AppSpacing.l),
                SegmentedButton<AllocationKind>(
                  showSelectedIcon: false,
                  segments: [
                    for (final kind in AllocationKind.values)
                      ButtonSegment(
                        value: kind,
                        icon: Icon(_kindIcon(kind)),
                        label: Text(kind.shortLabel),
                      ),
                  ],
                  selected: {vm.kind},
                  onSelectionChanged: (s) => vm.setKind(s.first),
                ),
                const SizedBox(height: AppSpacing.l),
                SegmentedButton<AllocationAmountType>(
                  segments: const [
                    ButtonSegment(
                      value: AllocationAmountType.fixed,
                      label: Text('Fixed'),
                    ),
                    ButtonSegment(
                      value: AllocationAmountType.percentOfSalary,
                      label: Text('% of salary'),
                    ),
                  ],
                  selected: {vm.amountType},
                  onSelectionChanged: (s) => vm.setAmountType(s.first),
                ),
                const SizedBox(height: AppSpacing.l),
                if (vm.amountType == AllocationAmountType.fixed)
                  AmountInputField(
                    controller: _amountController,
                    onChanged: vm.setFixedAmount,
                  )
                else
                  TextField(
                    controller: _percentController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Percent of salary',
                      suffixText: '%',
                      errorText: vm.percentError,
                    ),
                    onChanged: vm.setPercentText,
                  ),
                const SizedBox(height: AppSpacing.l),
                if (vm.targetOptions.isEmpty)
                  EmptyState(
                    icon: Icons.info_outline,
                    message: _emptyTargetsMessage(vm.kind),
                  )
                else
                  DropdownButtonFormField<int>(
                    key: ValueKey(vm.kind),
                    initialValue: vm.targetId,
                    decoration: const InputDecoration(labelText: 'Goes to'),
                    items: [
                      for (final option in vm.targetOptions)
                        DropdownMenuItem(
                          value: option.key,
                          child: Text(option.value),
                        ),
                    ],
                    onChanged: vm.setTarget,
                  ),
                const SizedBox(height: AppSpacing.l),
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
    );
  }
}
