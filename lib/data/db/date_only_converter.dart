import 'package:drift/drift.dart';
import 'package:kharcha/core/time/date_only.dart';

class DateOnlyConverter extends TypeConverter<DateTime, int> {
  const DateOnlyConverter();

  @override
  DateTime fromSql(int fromDb) => DateOnly.fromStorage(fromDb);

  @override
  int toSql(DateTime value) => DateOnly.toStorage(value);
}
