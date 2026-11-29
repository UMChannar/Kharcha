import 'package:drift/drift.dart';
import 'package:kharcha/domain/models/holding_category.dart';

@DataClassName('Holding')
class Holdings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60).unique()();
  TextColumn get category => textEnum<HoldingCategory>()();
  TextColumn get notes => text().withLength(max: 200).nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
}
