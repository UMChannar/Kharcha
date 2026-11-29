import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/date_only.dart';

void main() {
  test('storage is UTC midnight of the calendar day', () {
    final stored = DateOnly.toStorage(DateTime(2026, 12, 1, 23, 59));
    expect(
      DateTime.fromMillisecondsSinceEpoch(stored * 1000, isUtc: true),
      DateTime.utc(2026, 12, 1),
    );
  });

  test('1 Dec stays 1 Dec: storage ignores time of day and offset', () {
    final utcMidnight =
        DateTime.utc(2026, 12, 1).millisecondsSinceEpoch ~/ 1000;
    expect(DateOnly.toStorage(DateTime(2026, 12, 1)), utcMidnight);
    expect(DateOnly.toStorage(DateTime(2026, 12, 1, 23, 59)), utcMidnight);
    expect(DateOnly.toStorage(DateTime.utc(2026, 12, 1)), utcMidnight);
    expect(DateOnly.fromStorage(utcMidnight), DateTime(2026, 12, 1));
  });

  test('round trip keeps year, month and day', () {
    for (final d in [
      DateTime(2026, 1, 1),
      DateTime(2026, 2, 28),
      DateTime(2028, 2, 29),
      DateTime(2026, 12, 31, 23, 59, 59),
    ]) {
      expect(
        DateOnly.fromStorage(DateOnly.toStorage(d)),
        DateTime(d.year, d.month, d.day),
      );
    }
  });
}
