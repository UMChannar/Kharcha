import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';

void main() {
  test('next and previous cross year boundaries', () {
    expect(const YearMonth(2026, 12).next(), const YearMonth(2027, 1));
    expect(const YearMonth(2027, 1).previous(), const YearMonth(2026, 12));
  });

  test('contains', () {
    const m = YearMonth(2026, 2);
    expect(m.contains(DateTime(2026, 2, 28, 23, 59)), isTrue);
    expect(m.contains(DateTime(2026, 3)), isFalse);
  });

  test('daysInMonth', () {
    expect(const YearMonth(2026, 2).daysInMonth, 28);
    expect(const YearMonth(2028, 2).daysInMonth, 29);
  });

  test('compare and equality', () {
    expect(const YearMonth(2026, 1).compareTo(const YearMonth(2026, 2)), -1);
    expect(const YearMonth(2026, 1), const YearMonth(2026, 1));
    expect(const YearMonth(2026, 1).endExclusive, DateTime(2026, 2));
  });
}
