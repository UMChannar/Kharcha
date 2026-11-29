import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/category_total.dart';
import 'package:kharcha/domain/models/day_total.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/domain/models/month_total.dart';

class SpendingSummary {
  const SpendingSummary._();

  static int total(List<ExpenseWithCategory> items) =>
      items.fold(0, (sum, e) => sum + e.expense.amountPaisa);

  static List<CategoryTotal> byCategory(List<ExpenseWithCategory> items) {
    final totals = <int, int>{};
    final categories = <int, ExpenseCategory>{};
    for (final item in items) {
      totals.update(
        item.category.id,
        (v) => v + item.expense.amountPaisa,
        ifAbsent: () => item.expense.amountPaisa,
      );
      categories[item.category.id] = item.category;
    }
    final grand = totals.values.fold(0, (a, b) => a + b);
    final result = [
      for (final entry in totals.entries)
        CategoryTotal(
          category: categories[entry.key]!,
          totalPaisa: entry.value,
          share: grand == 0 ? 0 : entry.value / grand,
        ),
    ]..sort((a, b) => b.totalPaisa.compareTo(a.totalPaisa));
    return result;
  }

  static List<DayTotal> byDay(List<ExpenseWithCategory> items) {
    final totals = <DateTime, int>{};
    final counts = <DateTime, int>{};
    for (final item in items) {
      final d = item.expense.spentOn;
      final day = DateTime(d.year, d.month, d.day);
      totals.update(
        day,
        (v) => v + item.expense.amountPaisa,
        ifAbsent: () => item.expense.amountPaisa,
      );
      counts.update(day, (v) => v + 1, ifAbsent: () => 1);
    }
    return [
      for (final entry in totals.entries)
        DayTotal(
          day: entry.key,
          totalPaisa: entry.value,
          count: counts[entry.key]!,
        ),
    ]..sort((a, b) => b.day.compareTo(a.day));
  }

  static List<MonthTotal> byMonth(
    List<ExpenseWithCategory> items,
    YearMonth from,
    YearMonth to,
  ) {
    final totals = <YearMonth, int>{};
    for (final item in items) {
      totals.update(
        YearMonth.fromDate(item.expense.spentOn),
        (v) => v + item.expense.amountPaisa,
        ifAbsent: () => item.expense.amountPaisa,
      );
    }
    final result = <MonthTotal>[];
    for (var m = from; m.compareTo(to) <= 0; m = m.next()) {
      result.add(MonthTotal(month: m, totalPaisa: totals[m] ?? 0));
    }
    return result;
  }
}
