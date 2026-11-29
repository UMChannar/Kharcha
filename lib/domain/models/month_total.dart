import 'package:flutter/foundation.dart';
import 'package:kharcha/core/time/year_month.dart';

@immutable
class MonthTotal {
  const MonthTotal({required this.month, required this.totalPaisa});

  final YearMonth month;
  final int totalPaisa;
}
