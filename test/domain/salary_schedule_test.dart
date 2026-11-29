import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/salary_schedule.dart';

void main() {
  const dec = YearMonth(2026, 12);
  const jan = YearMonth(2027, 1);
  const feb = YearMonth(2027, 2);

  List<YearMonth> pending(
    DateTime today, {
    int day = 1,
    YearMonth? start = dec,
    Set<YearMonth> processed = const {},
  }) => SalarySchedule.pendingMonths(
    today: today,
    salaryDay: day,
    trackingStart: start,
    processed: processed,
  );

  group('pendingMonths', () {
    test('nothing before the tracking start month', () {
      expect(pending(DateTime(2026, 11, 30)), isEmpty);
    });

    test('current month appears on and after the salary day', () {
      expect(pending(DateTime(2026, 12, 1)), [dec]);
      expect(pending(DateTime(2026, 12, 4)), [dec]);
    });

    test('current month waits for a later salary day', () {
      expect(pending(DateTime(2026, 12, 1), day: 2), isEmpty);
    });

    test('missed months come oldest first', () {
      expect(pending(DateTime(2027, 2, 3)), [dec, jan, feb]);
    });

    test('processed months are excluded', () {
      expect(pending(DateTime(2027, 2, 3), processed: {dec}), [jan, feb]);
    });

    test('not set up means nothing pending', () {
      expect(pending(DateTime(2027, 2, 3), start: null), isEmpty);
    });

    test('salary day 28 in February', () {
      expect(pending(DateTime(2027, 2, 27), day: 28), [dec, jan]);
      expect(pending(DateTime(2027, 2, 28), day: 28), [dec, jan, feb]);
    });
  });

  group('suggestedTrackingStart', () {
    test('before the salary day', () {
      expect(
        SalarySchedule.suggestedTrackingStart(DateTime(2026, 11, 29), 1),
        dec,
      );
    });

    test('on the salary day', () {
      expect(
        SalarySchedule.suggestedTrackingStart(DateTime(2026, 12, 1), 1),
        dec,
      );
    });

    test('after the salary day', () {
      expect(
        SalarySchedule.suggestedTrackingStart(DateTime(2026, 12, 2), 1),
        jan,
      );
    });
  });

  test('salaryDate uses the month and day', () {
    expect(SalarySchedule.salaryDate(dec, 25), DateTime(2026, 12, 25));
  });
}
