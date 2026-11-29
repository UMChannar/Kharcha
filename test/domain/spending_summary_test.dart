import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/domain/spending_summary.dart';

ExpenseCategory _cat(int id, String name) => ExpenseCategory(
  id: id,
  name: name,
  iconKey: 'other',
  paletteIndex: 0,
  sortOrder: id,
  archived: false,
);

ExpenseWithCategory _item(int id, ExpenseCategory c, int paisa, DateTime d) {
  return ExpenseWithCategory(
    expense: Expense(
      id: id,
      amountPaisa: paisa,
      categoryId: c.id,
      spentOn: d,
      createdAt: d,
    ),
    category: c,
  );
}

void main() {
  final food = _cat(1, 'Food');
  final bills = _cat(2, 'Bills');
  final items = [
    _item(1, food, 25000, DateTime(2026, 11, 3)),
    _item(2, bills, 75000, DateTime(2026, 11, 3)),
    _item(3, food, 10000, DateTime(2026, 9, 20)),
  ];

  test('byCategory sorted descending with shares summing to 1', () {
    final result = SpendingSummary.byCategory(items);
    expect(result.first.category.name, 'Bills');
    expect(result.first.totalPaisa, 75000);
    expect(result.fold(0.0, (s, e) => s + e.share), closeTo(1, 1e-9));
  });

  test('byDay groups and sorts newest first', () {
    final result = SpendingSummary.byDay(items);
    expect(result.length, 2);
    expect(result.first.day, DateTime(2026, 11, 3));
    expect(result.first.totalPaisa, 100000);
    expect(result.first.count, 2);
  });

  test('byMonth includes zero months', () {
    final result = SpendingSummary.byMonth(
      items,
      const YearMonth(2026, 9),
      const YearMonth(2026, 11),
    );
    expect(result.map((e) => e.totalPaisa), [10000, 0, 100000]);
  });

  test('total and empty input', () {
    expect(SpendingSummary.total(items), 110000);
    expect(SpendingSummary.byCategory(const []), isEmpty);
  });
}
