import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_text.dart';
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

  Widget _build(BuildContext context, ExpenseListViewModel vm) {
    return Column(
      children: [
        MonthSwitcher(
          value: vm.selectedMonth,
          max: vm.currentMonth,
          onChanged: vm.setMonth,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Total '),
            MoneyText(paisa: vm.monthTotalPaisa),
          ],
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
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
                  children: [
                    for (final (day, items) in vm.groups) ...[
                      DayGroupHeader(
                        day: day.day,
                        today: vm.today,
                        totalPaisa: day.totalPaisa,
                      ),
                      for (final item in items)
                        ExpenseTile(
                          item: item,
                          onTap: () => ExpenseEditorSheet.show(
                            context,
                            existing: item.expense,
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
