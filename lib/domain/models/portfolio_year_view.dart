import 'package:flutter/foundation.dart';
import 'package:kharcha/domain/models/holding_year_row.dart';
import 'package:kharcha/domain/models/performance_month_row.dart';
import 'package:kharcha/domain/models/year_amounts.dart';
import 'package:kharcha/domain/models/year_end_summary.dart';

@immutable
class PortfolioYearView {
  const PortfolioYearView({
    required this.year,
    required this.sipRows,
    required this.sipTotals,
    required this.performance,
    required this.yearEnd,
    required this.dividendRows,
    required this.dividendTotals,
  });

  final int year;
  final List<HoldingYearRow> sipRows;
  final YearAmounts sipTotals;
  final List<PerformanceMonthRow> performance;
  final YearEndSummary yearEnd;
  final List<HoldingYearRow> dividendRows;
  final YearAmounts dividendTotals;
}
