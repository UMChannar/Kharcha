import 'package:flutter/foundation.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/holding_summary_row.dart';

@immutable
class PortfolioSummary {
  const PortfolioSummary({
    required this.rows,
    required this.totalInvestedPaisa,
    required this.holdingCount,
    required this.largest,
    required this.totalDividendsPaisa,
    required this.dividendYieldOnCost,
    required this.latestValuationMonth,
    required this.latestValuePaisa,
    required this.latestProfitLossPaisa,
  });

  final List<HoldingSummaryRow> rows;
  final int totalInvestedPaisa;
  final int holdingCount;
  final HoldingSummaryRow? largest;
  final int totalDividendsPaisa;
  final double dividendYieldOnCost;
  final YearMonth? latestValuationMonth;
  final int? latestValuePaisa;
  final int? latestProfitLossPaisa;
}
