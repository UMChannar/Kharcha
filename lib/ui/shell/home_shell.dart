import 'package:flutter/material.dart';
import 'package:kharcha/ui/home/home_screen.dart';
import 'package:kharcha/ui/investments/portfolio_summary_screen.dart';
import 'package:kharcha/ui/salary/salary_history_screen.dart';
import 'package:kharcha/ui/savings/savings_list_screen.dart';
import 'package:kharcha/ui/shell/nav_icon.dart';
import 'package:kharcha/ui/spending/spending_screen.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _selectTab(int index) => setState(() => _index = index);

  static const _tabs = [
    (NavIconKind.home, 'Home'),
    (NavIconKind.spending, 'Spending'),
    (NavIconKind.savings, 'Savings'),
    (NavIconKind.invest, 'Invest'),
    (NavIconKind.salary, 'Salary'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(
            onOpenSpending: () => _selectTab(1),
            onOpenSavings: () => _selectTab(2),
            onOpenInvest: () => _selectTab(3),
          ),
          const SpendingScreen(),
          const SavingsListScreen(),
          const PortfolioSummaryScreen(),
          const SalaryHistoryScreen(isTab: true),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(top: BorderSide(color: colors.surfaceBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s,
              vertical: AppSpacing.s,
            ),
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: _buildTabItem(
                      context,
                      kind: _tabs[i].$1,
                      label: _tabs[i].$2,
                      selected: _index == i,
                      onTap: () => _selectTab(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem(
    BuildContext context, {
    required NavIconKind kind,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final fg = selected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurfaceVariant;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primaryContainer
              : Colors.transparent,
          borderRadius: AppRadii.small,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NavIcon(kind: kind, color: fg),
            const SizedBox(height: 3),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: fg,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
