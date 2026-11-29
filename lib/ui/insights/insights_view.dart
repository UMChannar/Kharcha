import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/month_switcher.dart';
import 'package:kharcha/ui/insights/insights_view_model.dart';
import 'package:kharcha/ui/insights/widgets/category_breakdown_list.dart';
import 'package:kharcha/ui/insights/widgets/daily_totals_list.dart';
import 'package:kharcha/ui/insights/widgets/monthly_trend_list.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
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
    final Widget content;
    if (vm.isLoading) {
      content = const LoadingView();
    } else {
      content = switch (vm.mode) {
        InsightsMode.byCategory =>
          vm.categoryTotals.isEmpty
              ? const EmptyState(
                  icon: Icons.insights_outlined,
                  message: 'No expenses for this month.',
                )
              : CategoryBreakdownList(items: vm.categoryTotals),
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
          padding: const EdgeInsets.all(AppSpacing.l),
          child: SegmentedButton<InsightsMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(
                value: InsightsMode.byCategory,
                label: Text('Category'),
              ),
              ButtonSegment(value: InsightsMode.byDay, label: Text('Day')),
              ButtonSegment(value: InsightsMode.byMonth, label: Text('Month')),
            ],
            selected: {vm.mode},
            onSelectionChanged: (s) => vm.setMode(s.first),
          ),
        ),
        if (vm.mode != InsightsMode.byMonth)
          MonthSwitcher(
            value: vm.selectedMonth,
            max: vm.currentMonth,
            onChanged: vm.setMonth,
          ),
        if (vm.errorMessage != null)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: ErrorBanner(message: vm.errorMessage!),
          ),
        Expanded(child: content),
      ],
    );
  }
}
