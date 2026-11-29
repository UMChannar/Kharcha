// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';

@DataClassName('SalaryRun')
class SalaryRuns extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get year => integer().check(year.isBetweenValues(2000, 2100))();
  IntColumn get month => integer().check(month.isBetweenValues(1, 12))();
  TextColumn get status => textEnum<SalaryRunStatus>()();
  IntColumn get salaryPaisa =>
      integer().nullable().check(salaryPaisa.isBiggerThanValue(0))();
  DateTimeColumn get processedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {year, month},
  ];
}
