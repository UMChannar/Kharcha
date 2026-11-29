// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';
import 'package:kharcha/data/db/tables/expense_categories_table.dart';
import 'package:kharcha/data/db/tables/holdings_table.dart';
import 'package:kharcha/data/db/tables/savings_accounts_table.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';

@DataClassName('AllocationRule')
class AllocationRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 40)();
  TextColumn get kind => textEnum<AllocationKind>()();
  TextColumn get amountType => textEnum<AllocationAmountType>()();
  IntColumn get fixedAmountPaisa =>
      integer().nullable().check(fixedAmountPaisa.isBiggerThanValue(0))();
  IntColumn get percentBasisPoints => integer().nullable().check(
    percentBasisPoints.isBetweenValues(1, 10000),
  )();
  IntColumn get targetCategoryId =>
      integer().nullable().references(ExpenseCategories, #id)();
  IntColumn get targetSavingsAccountId =>
      integer().nullable().references(SavingsAccounts, #id)();
  IntColumn get targetHoldingId =>
      integer().nullable().references(Holdings, #id)();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}
