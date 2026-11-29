import 'package:flutter/foundation.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/salary_draft_line.dart';

@immutable
class SalaryDraft {
  const SalaryDraft({
    required this.month,
    required this.salaryDate,
    required this.salaryPaisa,
    required this.lines,
  });

  final YearMonth month;
  final DateTime salaryDate;
  final int? salaryPaisa;
  final List<SalaryDraftLine> lines;

  int get allocatedPaisa =>
      lines.where((l) => l.included).fold(0, (sum, l) => sum + l.amountPaisa);

  int get spendingMoneyPaisa => (salaryPaisa ?? 0) - allocatedPaisa;

  SalaryDraft copyWith({int? salaryPaisa, List<SalaryDraftLine>? lines}) {
    return SalaryDraft(
      month: month,
      salaryDate: salaryDate,
      salaryPaisa: salaryPaisa ?? this.salaryPaisa,
      lines: lines ?? this.lines,
    );
  }
}
