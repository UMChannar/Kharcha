// ignore_for_file: recursive_getters (drift check() idiom)
import 'package:drift/drift.dart';

@DataClassName('PortfolioValuation')
class PortfolioValuations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get year => integer().check(year.isBetweenValues(2000, 2100))();
  IntColumn get month => integer().check(month.isBetweenValues(1, 12))();
  IntColumn get valuePaisa =>
      integer().check(valuePaisa.isBiggerOrEqualValue(0))();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {year, month},
  ];
}
