import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/holding_year_row.dart';
import 'package:kharcha/domain/models/year_amounts.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/keep_alive_tab.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_grid.dart';
import 'package:kharcha/ui/common/money_grid_row.dart';
import 'package:kharcha/ui/common/year_switcher.dart';
import 'package:kharcha/ui/investments/investment_year_view_model.dart';
import 'package:kharcha/ui/investments/widgets/performance_month_card.dart';
import 'package:kharcha/ui/investments/widgets/year_end_summary_card.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class InvestmentYearScreen extends StatelessWidget {
  const InvestmentYearScreen({super.key, required this.initialYear});

  final int initialYear;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => InvestmentYearViewModel(
        investments: context.read<InvestmentRepository>(),
        clock: context.read<Clock>(),
        initialYear: initialYear,
      ),
      builder: (context, _) =>
          _build(context, context.watch<InvestmentYearViewModel>()),
    );
  }

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  MoneyGridRow _gridRow(String label, YearAmounts amounts) => MoneyGridRow(
    label: label,
    paisa: [amounts.carriedInPaisa, ...amounts.monthsPaisa, amounts.totalPaisa],
  );

  Widget _grid(
    List<HoldingYearRow> rows,
    YearAmounts totals, {
    required String carriedLabel,
    required String totalLabel,
  }) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        MoneyGrid(
          columns: ['Holding', carriedLabel, ..._months, totalLabel],
          rows: [for (final r in rows) _gridRow(r.holding.name, r.amounts)],
          totalsRow: _gridRow('TOTAL', totals),
        ),
      ],
    );
  }

  Widget _performance(BuildContext context, InvestmentYearViewModel vm) {
    final currentMonth = YearMonth.fromDate(context.read<Clock>().today());
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        YearEndSummaryCard(summary: vm.view.yearEnd),
        const SizedBox(height: AppSpacing.m),
        for (final row in vm.view.performance)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.m),
            child: PerformanceMonthCard(
              row: row,
              editable: row.month.compareTo(currentMonth) <= 0,
            ),
          ),
      ],
    );
  }

  Widget _build(BuildContext context, InvestmentYearViewModel vm) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: YearSwitcher(
            value: vm.year,
            min: vm.minYear,
            max: vm.maxYear,
            onChanged: vm.setYear,
          ),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'SIP'),
              Tab(text: 'Performance'),
              Tab(text: 'Dividends'),
            ],
          ),
        ),
        body: vm.isLoading
            ? const LoadingView()
            : vm.errorMessage != null
            ? ErrorBanner(message: vm.errorMessage!)
            : TabBarView(
                children: [
                  KeepAliveTab(
                    child: _grid(
                      vm.view.sipRows,
                      vm.view.sipTotals,
                      carriedLabel: 'Carried in',
                      totalLabel: 'Total',
                    ),
                  ),
                  KeepAliveTab(child: _performance(context, vm)),
                  KeepAliveTab(
                    child: _grid(
                      vm.view.dividendRows,
                      vm.view.dividendTotals,
                      carriedLabel: 'Prior years',
                      totalLabel: 'Total received',
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
