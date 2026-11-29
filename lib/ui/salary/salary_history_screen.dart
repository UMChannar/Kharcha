import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/salary/salary_confirm_screen.dart';
import 'package:kharcha/ui/salary/salary_history_view_model.dart';
import 'package:kharcha/ui/salary/widgets/salary_run_tile.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class SalaryHistoryScreen extends StatelessWidget {
  const SalaryHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalaryHistoryViewModel(
        salary: context.read<SalaryRepository>(),
        settings: context.read<SettingsRepository>(),
        clock: context.read<Clock>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<SalaryHistoryViewModel>()),
    );
  }

  Widget _build(BuildContext context, SalaryHistoryViewModel vm) {
    final pending = vm.pending;
    return Scaffold(
      appBar: AppBar(title: const Text('Salary history')),
      body: vm.isLoading
          ? const LoadingView()
          : pending.isEmpty && vm.summaries.isEmpty
          ? const EmptyState(
              icon: Icons.history,
              message: 'No salary recorded yet.',
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                if (vm.errorMessage != null) ...[
                  ErrorBanner(message: vm.errorMessage!),
                  const SizedBox(height: AppSpacing.m),
                ],
                if (pending.isNotEmpty) ...[
                  const SectionHeader(title: 'Waiting'),
                  for (final month in pending)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(DateFormat('MMMM yyyy').format(month.start)),
                      trailing: FilledButton.tonal(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => SalaryConfirmScreen(month: month),
                          ),
                        ),
                        child: const Text('Record'),
                      ),
                    ),
                ],
                if (vm.summaries.isNotEmpty) ...[
                  const SectionHeader(title: 'History'),
                  for (final summary in vm.summaries)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.m),
                      child: SalaryRunTile(summary: summary),
                    ),
                ],
              ],
            ),
    );
  }
}
