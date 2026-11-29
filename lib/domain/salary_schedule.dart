import 'package:kharcha/core/time/year_month.dart';

class SalarySchedule {
  const SalarySchedule._();

  static DateTime salaryDate(YearMonth month, int salaryDay) =>
      DateTime(month.year, month.month, salaryDay);

  /// Months whose salary day has arrived and that were not recorded or
  /// skipped yet, oldest first. Empty until tracking has been set up.
  static List<YearMonth> pendingMonths({
    required DateTime today,
    required int salaryDay,
    required YearMonth? trackingStart,
    required Set<YearMonth> processed,
  }) {
    if (trackingStart == null) {
      return const [];
    }
    final current = YearMonth.fromDate(today);
    final result = <YearMonth>[];
    for (
      var month = trackingStart;
      month.compareTo(current) <= 0;
      month = month.next()
    ) {
      if (processed.contains(month)) {
        continue;
      }
      if (month.compareTo(current) < 0 || today.day >= salaryDay) {
        result.add(month);
      }
    }
    return result;
  }

  /// This month if its salary day has not passed, otherwise next month.
  static YearMonth suggestedTrackingStart(DateTime today, int salaryDay) {
    final current = YearMonth.fromDate(today);
    return today.day <= salaryDay ? current : current.next();
  }
}
