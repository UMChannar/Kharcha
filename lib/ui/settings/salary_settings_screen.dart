import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/month_switcher.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/settings/salary_settings_view_model.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class SalarySettingsScreen extends StatefulWidget {
  const SalarySettingsScreen({super.key});

  @override
  State<SalarySettingsScreen> createState() => _SalarySettingsScreenState();
}

class _SalarySettingsScreenState extends State<SalarySettingsScreen> {
  final TextEditingController _salaryController = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _salaryController.dispose();
    super.dispose();
  }

  void _fillOnce(SalarySettingsViewModel vm) {
    if (_filled || !vm.isLoaded) {
      return;
    }
    _filled = true;
    final salary = vm.defaultSalaryPaisa;
    if (salary != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _salaryController.text = MoneyFormatter.formatPlain(salary);
        }
      });
    }
  }

  Future<void> _save(SalarySettingsViewModel vm) async {
    final navigator = Navigator.of(context);
    if (await vm.save()) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalarySettingsViewModel(
        settings: context.read<SettingsRepository>(),
        clock: context.read<Clock>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<SalarySettingsViewModel>()),
    );
  }

  Widget _build(BuildContext context, SalarySettingsViewModel vm) {
    _fillOnce(vm);
    return Scaffold(
      appBar: AppBar(title: const Text('Salary settings')),
      body: !vm.isLoaded
          ? const LoadingView()
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                DropdownButtonFormField<int>(
                  initialValue: vm.salaryDay,
                  decoration: const InputDecoration(labelText: 'Salary day'),
                  items: [
                    for (var day = 1; day <= 28; day++)
                      DropdownMenuItem(value: day, child: Text('$day')),
                  ],
                  onChanged: (day) {
                    if (day != null) {
                      vm.setSalaryDay(day);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.l),
                AmountInputField(
                  controller: _salaryController,
                  label: 'Usual salary',
                  onChanged: (paisa) => vm.setDefaultSalary(
                    paisa,
                    isInvalid:
                        paisa == null &&
                        _salaryController.text.trim().isNotEmpty,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Start salary tracking from',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                MonthSwitcher(
                  value: vm.trackingStart,
                  min: vm.earliestTrackingStart,
                  max: vm.latestTrackingStart,
                  onChanged: vm.setTrackingStart,
                ),
                Text(
                  "You'll be asked to record your salary from this month on "
                  'salary day.',
                  style: Theme.of(context).textTheme.bodySmall,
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
