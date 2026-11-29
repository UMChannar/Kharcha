import 'package:flutter/foundation.dart';

@immutable
class YearEndSummary {
  const YearEndSummary({
    required this.sipTotalPaisa,
    required this.totalInvestedPaisa,
    required this.decProfitLossPaisa,
    required this.decReturnFraction,
    required this.dividendsPaisa,
  });

  final int sipTotalPaisa;
  final int totalInvestedPaisa;
  final int? decProfitLossPaisa;
  final double? decReturnFraction;
  final int dividendsPaisa;
}
