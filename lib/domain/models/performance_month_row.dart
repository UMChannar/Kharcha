import 'package:flutter/foundation.dart';
import 'package:kharcha/core/time/year_month.dart';

@immutable
class PerformanceMonthRow {
  const PerformanceMonthRow({
    required this.month,
    required this.sipAddedPaisa,
    required this.totalInvestedPaisa,
    required this.valuePaisa,
    required this.profitLossPaisa,
    required this.returnFraction,
    required this.dividendsPaisa,
  });

  final YearMonth month;
  final int sipAddedPaisa;
  final int totalInvestedPaisa;
  final int? valuePaisa;
  final int? profitLossPaisa;
  final double? returnFraction;
  final int dividendsPaisa;
}
