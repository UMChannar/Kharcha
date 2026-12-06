import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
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
import 'package:kharcha/ui/home/widgets/top_categories_card.dart';
import 'package:kharcha/ui/more/more_screen.dart';
import 'package:kharcha/ui/salary/salary_confirm_screen.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onOpenSpending,
    this.onOpenSavings,
    this.onOpenInvest,
  });

  final VoidCallback? onOpenSpending;
  final VoidCallback? onOpenSavings;
  final VoidCallback? onOpenInvest;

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
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final monthLabel = DateFormat('MMMM yyyy').format(vm.currentMonth.start);
    return Scaffold(
      body: SafeArea(
        child: vm.isLoading
            ? const LoadingView()
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.l,
                  AppSpacing.m,
                  AppSpacing.l,
                  AppSpacing.xl,
                ),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              monthLabel,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            Text('Kharcha', style: theme.textTheme.titleLarge),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Settings & More',
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const MoreScreen(),
                          ),
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: theme.colorScheme.surface,
                          side: BorderSide(color: colors.surfaceBorder),
                          fixedSize: const Size(40, 40),
                        ),
                        icon: Icon(
                          Icons.settings_outlined,
                          size: 20,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s),
                      FilledButton(
                        onPressed: () => ExpenseEditorSheet.show(context),
                        style: FilledButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: EdgeInsets.zero,
                          fixedSize: const Size(40, 40),
                        ),
                        child: const Icon(Icons.add, size: 22),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                  if (vm.errorMessage != null) ...[
                    ErrorBanner(message: vm.errorMessage!),
                    const SizedBox(height: AppSpacing.m),
                  ],
                  MonthSpendCard(
                    totalPaisa: vm.monthTotalPaisa,
                    spendingMoneyPaisa: vm.spendingMoneyPaisa,
                    discretionarySpentPaisa: vm.discretionarySpentPaisa,
                    leftPaisa: vm.leftPaisa,
                  ),
                  const SizedBox(height: AppSpacing.m),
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
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: SavingsTotalCard(
                            totalPaisa: vm.totalSavedPaisa,
                            potCount: vm.activePotCount,
                            onTap: onOpenSavings,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.m),
                        Expanded(
                          child: PortfolioGlanceCard(
                            summary: vm.portfolio,
                            onTap: onOpenInvest,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (vm.topCategories.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.m),
                    TopCategoriesCard(
                      items: vm.topCategories,
                      onOpenInsights: onOpenSpending,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.m),
                  SectionHeader(
                    title: 'Recent expenses',
                    trailing: onOpenSpending == null
                        ? null
                        : GestureDetector(
                            onTap: onOpenSpending,
                            child: Text(
                              'See all',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                  ),
                  if (vm.recent.isEmpty)
                    const SizedBox(
                      height: 160,
                      child: EmptyState(
                        icon: Icons.receipt_long_outlined,
                        message: 'No expenses yet. Tap "+" to add one.',
                      ),
                    )
                  else
                    AppCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.l,
                        vertical: AppSpacing.xs,
                      ),
                      child: Column(
                        children: [
                          for (var i = 0; i < vm.recent.length; i++) ...[
                            ExpenseTile(
                              item: vm.recent[i],
                              onTap: () => ExpenseEditorSheet.show(
                                context,
                                existing: vm.recent[i].expense,
                              ),
                            ),
                            if (i < vm.recent.length - 1) const Divider(),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
