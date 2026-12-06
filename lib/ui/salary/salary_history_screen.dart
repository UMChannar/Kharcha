import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/home/widgets/salary_pending_card.dart';
import 'package:kharcha/ui/salary/salary_confirm_screen.dart';
import 'package:kharcha/ui/salary/salary_history_view_model.dart';
import 'package:kharcha/ui/salary/widgets/salary_run_tile.dart';
import 'package:kharcha/ui/settings/allocation_rule_list_screen.dart';
import 'package:kharcha/ui/settings/salary_settings_screen.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:provider/provider.dart';

class SalaryHistoryScreen extends StatelessWidget {
  const SalaryHistoryScreen({super.key, this.isTab = false});

  final bool isTab;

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
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final pending = vm.pending;
    final content = vm.isLoading
        ? const LoadingView()
        : pending.isEmpty && vm.summaries.isEmpty
        ? Column(
            children: [
              if (isTab) _tabHeader(context, theme, colors),
              const Expanded(
                child: EmptyState(
                  icon: Icons.account_balance_wallet_outlined,
                  message: 'No salary recorded yet.',
                ),
              ),
            ],
          )
        : ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.l,
              AppSpacing.m,
              AppSpacing.l,
              AppSpacing.xl,
            ),
            children: [
              if (isTab) ...[
                _tabHeader(context, theme, colors, padded: false),
                const SizedBox(height: AppSpacing.l),
              ],
              if (vm.errorMessage != null) ...[
                ErrorBanner(message: vm.errorMessage!),
                const SizedBox(height: AppSpacing.m),
              ],
              if (pending.isNotEmpty) ...[
                const SectionHeader(title: 'Waiting'),
                for (final month in pending) ...[
                  SalaryPendingCard(
                    month: month,
                    onReview: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SalaryConfirmScreen(month: month),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                ],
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
          );

    return Scaffold(
      appBar: isTab ? null : AppBar(title: const Text('Salary history')),
      body: isTab ? SafeArea(child: content) : content,
    );
  }

  Widget _tabHeader(
    BuildContext context,
    ThemeData theme,
    KharchaColors colors, {
    bool padded = true,
  }) {
    final row = Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SALARY DAY AUTOMATION',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              Text('Salary', style: theme.textTheme.titleLarge),
            ],
          ),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const AllocationRuleListScreen(),
            ),
          ),
          style: FilledButton.styleFrom(
            backgroundColor: theme.colorScheme.primaryContainer,
            foregroundColor: theme.colorScheme.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.m,
              vertical: AppSpacing.s,
            ),
            shape: const RoundedRectangleBorder(borderRadius: AppRadii.large),
          ),
          child: const Text('Rules'),
        ),
        const SizedBox(width: AppSpacing.s),
        IconButton(
          tooltip: 'Salary settings',
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const SalarySettingsScreen(),
            ),
          ),
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.surface,
            side: BorderSide(color: colors.surfaceBorder),
            fixedSize: const Size(40, 40),
          ),
          icon: Icon(
            Icons.tune_outlined,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
    if (!padded) {
      return row;
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.l,
        AppSpacing.m,
        AppSpacing.l,
        AppSpacing.s,
      ),
      child: row,
    );
  }
}
