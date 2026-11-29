// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';
import 'package:kharcha/data/db/date_only_converter.dart';
import 'package:kharcha/data/db/tables/salary_runs_table.dart';
import 'package:kharcha/data/db/tables/savings_accounts_table.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';

@DataClassName('SavingsEntry')
class SavingsEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(
    SavingsAccounts,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get kind => textEnum<SavingsEntryKind>()();
  IntColumn get amountPaisa =>
      integer().check(amountPaisa.isBiggerThanValue(0))();
  IntColumn get entryDate => integer().map(const DateOnlyConverter())();
  TextColumn get note => text().withLength(max: 200).nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get salaryRunId =>
      integer().nullable().references(SalaryRuns, #id)();
}
