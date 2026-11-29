import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/resume_listener.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/expenses/expense_editor_sheet.dart';
import 'package:kharcha/ui/expenses/widgets/expense_tile.dart';
import 'package:kharcha/ui/home/home_view_model.dart';
import 'package:kharcha/ui/home/widgets/month_spend_card.dart';
import 'package:kharcha/ui/home/widgets/portfolio_glance_card.dart';
import 'package:kharcha/ui/home/widgets/salary_pending_card.dart';
import 'package:kharcha/ui/home/widgets/savings_total_card.dart';
import 'package:kharcha/ui/salary/salary_confirm_screen.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeViewModel(
        expenses: context.read<ExpenseRepository>(),
        savings: context.read<SavingsRepository>(),
        investments: context.read<InvestmentRepository>(),
        salary: context.read<SalaryRepository>(),
        settings: context.read<SettingsRepository>(),
        clock: context.read<Clock>(),
      ),
      builder: (context, _) => ResumeListener(
        onResume: context.read<HomeViewModel>().refreshIfMonthChanged,
        child: _build(context, context.watch<HomeViewModel>()),
      ),
    );
  }

  Widget _build(BuildContext context, HomeViewModel vm) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    return Scaffold(
      appBar: AppBar(title: const Text('Kharcha')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ExpenseEditorSheet.show(context),
        icon: const Icon(Icons.add),
        label: const Text('Add expense'),
      ),
      body: vm.isLoading
          ? const LoadingView()
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                if (vm.errorMessage != null) ...[
                  ErrorBanner(message: vm.errorMessage!),
                  const SizedBox(height: AppSpacing.l),
                ],
                if (vm.pendingMonth case final month?) ...[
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
                MonthSpendCard(
                  totalPaisa: vm.monthTotalPaisa,
                  spendingMoneyPaisa: vm.spendingMoneyPaisa,
                  discretionarySpentPaisa: vm.discretionarySpentPaisa,
                  leftPaisa: vm.leftPaisa,
                ),
                const SizedBox(height: AppSpacing.m),
                SavingsTotalCard(totalPaisa: vm.totalSavedPaisa),
                const SizedBox(height: AppSpacing.m),
                PortfolioGlanceCard(summary: vm.portfolio),
                if (vm.topCategories.isNotEmpty) ...[
                  const SectionHeader(title: 'Top categories'),
                  for (final item in vm.topCategories)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.m),
                      child: LabeledProgressBar(
                        label: item.category.name,
                        paisa: item.totalPaisa,
                        fraction: item.share,
                        color: colors.categoryColor(item.category.paletteIndex),
                      ),
                    ),
                ],
                const SectionHeader(title: 'Recent expenses'),
                if (vm.recent.isEmpty)
                  const SizedBox(
                    height: 200,
                    child: EmptyState(
                      icon: Icons.receipt_long_outlined,
                      message: 'No expenses yet. Tap "Add expense" to start.',
                    ),
                  )
                else
                  for (final item in vm.recent)
                    ExpenseTile(
                      item: item,
                      onTap: () => ExpenseEditorSheet.show(
                        context,
                        existing: item.expense,
                      ),
                    ),
              ],
            ),
    );
  }
}
