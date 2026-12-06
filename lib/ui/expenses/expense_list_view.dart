import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/common/month_switcher.dart';
import 'package:kharcha/ui/expenses/expense_editor_sheet.dart';
import 'package:kharcha/ui/expenses/expense_list_view_model.dart';
import 'package:kharcha/ui/expenses/widgets/day_group_header.dart';
import 'package:kharcha/ui/expenses/widgets/expense_tile.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class ExpenseListView extends StatelessWidget {
  const ExpenseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ExpenseListViewModel(
        expenseRepo: context.read<ExpenseRepository>(),
        clock: context.read<Clock>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<ExpenseListViewModel>()),
    );
  }

  int _dailyAveragePaisa(ExpenseListViewModel vm) {
    if (vm.monthTotalPaisa <= 0) {
      return 0;
    }
    final isCurrent = vm.selectedMonth == vm.currentMonth;
    final days = isCurrent
        ? vm.today.day.clamp(1, 31)
        : vm.selectedMonth.endExclusive
              .subtract(const Duration(days: 1))
              .day;
    return (vm.monthTotalPaisa / days).round();
  }

  Widget _build(BuildContext context, ExpenseListViewModel vm) {
    final theme = Theme.of(context);
    return Column(
      children: [
        MonthSwitcher(
          value: vm.selectedMonth,
          max: vm.currentMonth,
          onChanged: vm.setMonth,
        ),
        const SizedBox(height: AppSpacing.m),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
          child: AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Spent',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      MoneyText(
                        paisa: vm.monthTotalPaisa,
                        size: MoneyTextSize.large,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Daily Avg',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    MoneyText(paisa: _dailyAveragePaisa(vm)),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (vm.errorMessage != null)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: ErrorBanner(message: vm.errorMessage!),
          ),
        Expanded(
          child: vm.isLoading
              ? const LoadingView()
              : vm.groups.isEmpty
              ? const EmptyState(
                  icon: Icons.receipt_long_outlined,
                  message: 'No expenses this month.',
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.l,
                    AppSpacing.xs,
                    AppSpacing.l,
                    AppSpacing.xl,
                  ),
                  children: [
                    for (final (day, items) in vm.groups) ...[
                      DayGroupHeader(
                        day: day.day,
                        today: vm.today,
                        totalPaisa: day.totalPaisa,
                      ),
                      AppCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.l,
                          vertical: AppSpacing.xs,
                        ),
                        child: Column(
                          children: [
                            for (var i = 0; i < items.length; i++) ...[
                              ExpenseTile(
                                item: items[i],
                                onTap: () => ExpenseEditorSheet.show(
                                  context,
                                  existing: items[i].expense,
                                ),
                              ),
                              if (i < items.length - 1) const Divider(),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}
