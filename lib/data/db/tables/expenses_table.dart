// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';
import 'package:kharcha/data/db/date_only_converter.dart';
import 'package:kharcha/data/db/tables/salary_runs_table.dart';
import 'package:kharcha/data/db/tables/expense_categories_table.dart';

@DataClassName('Expense')
@TableIndex(name: 'expenses_spent_on', columns: {#spentOn})
class Expenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get amountPaisa =>
      integer().check(amountPaisa.isBiggerThanValue(0))();
  IntColumn get categoryId => integer().references(
    ExpenseCategories,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get note => text().withLength(max: 200).nullable()();
  IntColumn get spentOn => integer().map(const DateOnlyConverter())();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get salaryRunId =>
      integer().nullable().references(SalaryRuns, #id)();
}
