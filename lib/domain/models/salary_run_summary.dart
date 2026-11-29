import 'package:flutter/foundation.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';

@immutable
class SalaryRunSummary {
  const SalaryRunSummary({required this.run, required this.allocatedPaisa});

  final SalaryRun run;

  /// Sum of the records linked to this run. Derived, never stored.
  final int allocatedPaisa;

  YearMonth get month => YearMonth(run.year, run.month);

  bool get isConfirmed => run.status == SalaryRunStatus.confirmed;

  int? get spendingMoneyPaisa {
    final salary = run.salaryPaisa;
    return isConfirmed && salary != null ? salary - allocatedPaisa : null;
  }
}
