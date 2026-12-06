import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/domain/models/month_total.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/month_switcher.dart';
import 'package:kharcha/ui/insights/insights_view_model.dart';
import 'package:kharcha/ui/insights/widgets/daily_totals_list.dart';
import 'package:kharcha/ui/insights/widgets/monthly_trend_list.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:provider/provider.dart';

class InsightsView extends StatelessWidget {
  const InsightsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => InsightsViewModel(
        expenseRepo: context.read<ExpenseRepository>(),
        clock: context.read<Clock>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<InsightsViewModel>()),
    );
  }

  Widget _build(BuildContext context, InsightsViewModel vm) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final Widget content;
    if (vm.isLoading) {
      content = const LoadingView();
    } else {
      content = switch (vm.mode) {
        InsightsMode.byCategory => _buildOverview(context, vm, colors),
        InsightsMode.byDay =>
          vm.dayTotals.isEmpty
              ? const EmptyState(
                  icon: Icons.insights_outlined,
                  message: 'No expenses for this month.',
                )
              : DailyTotalsList(items: vm.dayTotals),
        InsightsMode.byMonth => MonthlyTrendList(items: vm.monthTotals),
      };
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
          child: Row(
            children: [
              for (final entry in const [
                (InsightsMode.byCategory, 'Overview'),
                (InsightsMode.byDay, 'By Day'),
                (InsightsMode.byMonth, '12 Months'),
              ]) ...[
                if (entry.$1 != InsightsMode.byCategory)
                  const SizedBox(width: AppSpacing.s),
                Expanded(
                  child: GestureDetector(
                    onTap: () => vm.setMode(entry.$1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xs + 2,
                      ),
                      decoration: BoxDecoration(
                        color: vm.mode == entry.$1
                            ? theme.colorScheme.primaryContainer
                            : theme.colorScheme.surface,
                        borderRadius: AppRadii.large,
                        border: Border.all(
                          color: vm.mode == entry.$1
                              ? theme.colorScheme.primary
                              : colors.surfaceBorder,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        entry.$2,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: vm.mode == entry.$1
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (vm.mode != InsightsMode.byMonth) ...[
          const SizedBox(height: AppSpacing.m),
          MonthSwitcher(
            value: vm.selectedMonth,
            max: vm.currentMonth,
            onChanged: vm.setMonth,
          ),
        ],
        if (vm.errorMessage != null)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: ErrorBanner(message: vm.errorMessage!),
          ),
        Expanded(child: content),
      ],
    );
  }

  Widget _buildOverview(
    BuildContext context,
    InsightsViewModel vm,
    KharchaColors colors,
  ) {
    final theme = Theme.of(context);
    final lastSix = vm.monthTotals.length > 6
        ? vm.monthTotals.sublist(vm.monthTotals.length - 6)
        : vm.monthTotals;
    if (vm.categoryTotals.isEmpty && lastSix.every((m) => m.totalPaisa == 0)) {
      return const EmptyState(
        icon: Icons.insights_outlined,
        message: 'No expenses for this month.',
      );
    }
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        if (lastSix.isNotEmpty) ...[
          _buildTrendCard(context, lastSix, colors),
          const SizedBox(height: AppSpacing.m),
        ],
        if (vm.categoryTotals.isNotEmpty)
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'By Category',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.m),
                for (var i = 0; i < vm.categoryTotals.length; i++) ...[
                  LabeledProgressBar(
                    label:
                        '${vm.categoryTotals[i].category.name} (${(vm.categoryTotals[i].share * 100).round()}%)',
                    paisa: vm.categoryTotals[i].totalPaisa,
                    fraction: vm.categoryTotals[i].share,
                    color: colors.categoryColor(
                      vm.categoryTotals[i].category.paletteIndex,
                    ),
                  ),
                  if (i < vm.categoryTotals.length - 1)
                    const SizedBox(height: AppSpacing.m),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildTrendCard(
    BuildContext context,
    List<MonthTotal> lastSix,
    KharchaColors colors,
  ) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final maxPaisa = lastSix.fold(
      0,
      (m, e) => e.totalPaisa > m ? e.totalPaisa : m,
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '6-Month Spending Trend',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          SizedBox(
            height: 108,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < lastSix.length; i++) ...[
                  if (i > 0) const SizedBox(width: AppSpacing.s),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: maxPaisa == 0
                                  ? 0.08
                                  : (lastSix[i].totalPaisa / maxPaisa).clamp(
                                      0.08,
                                      1.0,
                                    ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: i == lastSix.length - 1
                                      ? primary
                                      : colors.surfaceAlt,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(AppRadii.s),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          DateFormat('MMM').format(lastSix[i].month.start),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: i == lastSix.length - 1
                                ? theme.colorScheme.onSurface
                                : theme.colorScheme.onSurfaceVariant,
                            fontWeight: i == lastSix.length - 1
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
