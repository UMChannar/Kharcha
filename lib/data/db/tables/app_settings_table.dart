// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';

@DataClassName('AppSettingsRow')
class AppSettings extends Table {
  IntColumn get id =>
      integer().withDefault(const Constant(1)).check(id.equals(1))();
  IntColumn get salaryDay => integer()
      .withDefault(const Constant(1))
      .check(salaryDay.isBetweenValues(1, 28))();
  IntColumn get defaultSalaryPaisa =>
      integer().nullable().check(defaultSalaryPaisa.isBiggerThanValue(0))();
  IntColumn get trackingStartYear => integer().nullable()();
  IntColumn get trackingStartMonth => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
