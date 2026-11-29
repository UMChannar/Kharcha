import 'package:flutter/foundation.dart';
import 'package:kharcha/core/time/year_month.dart';

@immutable
class SalarySettings {
  const SalarySettings({
    required this.salaryDay,
    this.defaultSalaryPaisa,
    this.trackingStart,
  });

  final int salaryDay;
  final int? defaultSalaryPaisa;
  final YearMonth? trackingStart;

  bool get isSetUp => trackingStart != null;
}
