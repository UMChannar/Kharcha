// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';
import 'package:kharcha/data/db/date_only_converter.dart';
import 'package:kharcha/data/db/tables/salary_runs_table.dart';
import 'package:kharcha/data/db/tables/holdings_table.dart';
import 'package:kharcha/domain/models/record_source.dart';

@DataClassName('InvestmentContribution')
class InvestmentContributions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get holdingId =>
      integer().references(Holdings, #id, onDelete: KeyAction.restrict)();
  IntColumn get amountPaisa =>
      integer().check(amountPaisa.isBiggerThanValue(0))();
  IntColumn get contributedOn => integer().map(const DateOnlyConverter())();
  TextColumn get source => textEnum<RecordSource>()();
  TextColumn get note => text().withLength(max: 200).nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get salaryRunId =>
      integer().nullable().references(SalaryRuns, #id)();
}
