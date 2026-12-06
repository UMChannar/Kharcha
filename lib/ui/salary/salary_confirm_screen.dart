import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/salary/salary_confirm_view_model.dart';
import 'package:kharcha/ui/salary/salary_prompt_result.dart';
import 'package:kharcha/ui/salary/widgets/allocation_line_tile.dart';
import 'package:kharcha/ui/salary/widgets/spending_money_bar.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class SalaryConfirmScreen extends StatefulWidget {
  const SalaryConfirmScreen({super.key, required this.month});

  final YearMonth month;

  @override
  State<SalaryConfirmScreen> createState() => _SalaryConfirmScreenState();
}

class _SalaryConfirmScreenState extends State<SalaryConfirmScreen> {
  final TextEditingController _salaryController = TextEditingController();
  bool _filled = false;

  String get _monthLabel => DateFormat('MMMM yyyy').format(widget.month.start);

  @override
  void dispose() {
    _salaryController.dispose();
    super.dispose();
  }

  void _fillOnce(SalaryConfirmViewModel vm) {
    if (_filled || !vm.isLoaded) {
      return;
    }
    _filled = true;
    final salary = vm.draft?.salaryPaisa;
    if (salary != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _salaryController.text = MoneyFormatter.formatPlain(salary);
        }
      });
    }
  }

  void _finish(SalaryConfirmViewModel vm, SalaryPromptResult? result) {
    if (result == null || !mounted) {
      return;
    }
    final message = vm.errorMessage;
    if (message != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
    Navigator.of(context).pop(result);
  }

  Future<void> _confirm(SalaryConfirmViewModel vm) async =>
      _finish(vm, await vm.confirm());

  Future<void> _skip(SalaryConfirmViewModel vm) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Skip $_monthLabel?',
      message:
          "Nothing will be recorded and you won't be asked again for this "
          'month.',
      confirmLabel: 'Skip',
    );
    if (ok) {
      _finish(vm, await vm.skip());
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalaryConfirmViewModel(
        salary: context.read<SalaryRepository>(),
        settings: context.read<SettingsRepository>(),
        rules: context.read<AllocationRuleRepository>(),
        clock: context.read<Clock>(),
        month: widget.month,
      ),
      builder: (context, _) =>
          _build(context, context.watch<SalaryConfirmViewModel>()),
    );
  }

  Widget _build(BuildContext context, SalaryConfirmViewModel vm) {
    _fillOnce(vm);
    final draft = vm.draft;
    final problems = vm.validationMessages;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !vm.isBusy) {
          Navigator.of(context).pop(SalaryPromptResult.remindLater);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Salary for $_monthLabel'),
              if (vm.isLate)
                Text('(late)', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
        body: !vm.isLoaded
            ? const LoadingView()
            : ListView(
                padding: const EdgeInsets.all(AppSpacing.l),
                children: [
                  if (draft != null) ...[
                    AppCard(
                      child: AmountInputField(
                        controller: _salaryController,
                        label: 'Salary',
                        onChanged: vm.setSalary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.m),
                    SpendingMoneyBar(
                      salaryPaisa: draft.salaryPaisa,
                      allocatedPaisa: draft.allocatedPaisa,
                    ),
                    const SizedBox(height: AppSpacing.l),
                    if (draft.lines.isEmpty)
                      const SizedBox(
                        height: 180,
                        child: EmptyState(
                          icon: Icons.rule_outlined,
                          message:
                              'No allocation rules yet. Your whole salary '
                              'becomes spending money.',
                        ),
                      ),
                    for (final kind in AllocationKind.values)
                      if (draft.lines.any((l) => l.kind == kind)) ...[
                        SectionHeader(title: kind.label),
                        AppCard(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.s,
                            AppSpacing.m,
                            AppSpacing.m,
                            AppSpacing.xs,
                          ),
                          child: Column(
                            children: [
                              for (var i = 0; i < draft.lines.length; i++)
                                if (draft.lines[i].kind == kind)
                                  AllocationLineTile(
                                    key: ValueKey(draft.lines[i].ruleId),
                                    line: draft.lines[i],
                                    onIncludedChanged: (v) =>
                                        vm.setLineIncluded(i, v),
                                    onAmountChanged: (v) =>
                                        vm.setLineAmount(i, v),
                                  ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.m),
                      ],
                  ],
                  if (problems.isNotEmpty) ...[
                    ErrorBanner(message: problems.first),
                    const SizedBox(height: AppSpacing.m),
                  ],
                  if (vm.errorMessage != null) ...[
                    ErrorBanner(message: vm.errorMessage!),
                    const SizedBox(height: AppSpacing.m),
                  ],
                  PrimaryButton(
                    label: 'Confirm',
                    isBusy: vm.isBusy,
                    onPressed: vm.canConfirm ? () => _confirm(vm) : null,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: vm.isBusy ? null : () => _skip(vm),
                        child: const Text('Skip this month'),
                      ),
                      TextButton(
                        onPressed: vm.isBusy
                            ? null
                            : () => Navigator.of(
                                context,
                              ).pop(SalaryPromptResult.remindLater),
                        child: const Text('Remind me later'),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
