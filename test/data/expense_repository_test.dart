import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';

void main() {
  late AppDatabase db;
  late ExpenseRepository expenses;
  late CategoryRepository categories;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    expenses = ExpenseRepository(db);
    categories = CategoryRepository(db);
  });

  tearDown(() => db.close());

  test('default categories are seeded', () async {
    expect((await categories.getAll()).length, 10);
  });

  test('range includes last day of month and excludes next month', () async {
    final cat = (await categories.getAll()).first;
    await expenses.add(
      amountPaisa: 100,
      categoryId: cat.id,
      spentOn: DateTime(2026, 11, 30, 23, 59),
    );
    await expenses.add(
      amountPaisa: 200,
      categoryId: cat.id,
      spentOn: DateTime(2026, 12, 1),
    );
    const nov = YearMonth(2026, 11);
    final inNov = await expenses
        .watchInRange(nov.start, nov.endExclusive)
        .first;
    expect(inNov.length, 1);
    expect(inNov.first.expense.amountPaisa, 100);
    expect(inNov.first.expense.spentOn, DateTime(2026, 11, 30));
  });

  test('update and delete', () async {
    final cat = (await categories.getAll()).first;
    final id = await expenses.add(
      amountPaisa: 100,
      categoryId: cat.id,
      note: '  tea  ',
      spentOn: DateTime(2026, 11, 5),
    );
    final recent = await expenses.watchRecent(5).first;
    expect(recent.single.expense.note, 'tea');
    await expenses.update(recent.single.expense.copyWith(amountPaisa: 500));
    expect(
      (await expenses.watchRecent(5).first).single.expense.amountPaisa,
      500,
    );
    await expenses.delete(id);
    expect(await expenses.watchRecent(5).first, isEmpty);
  });

  test('category in use is archived, not deleted', () async {
    final cat = (await categories.getAll()).first;
    await expenses.add(
      amountPaisa: 100,
      categoryId: cat.id,
      spentOn: DateTime(2026, 11, 5),
    );
    await categories.deleteOrArchive(cat.id);
    final all = await categories.getAll();
    expect(all.length, 10);
    expect(all.firstWhere((c) => c.id == cat.id).archived, isTrue);
  });

  test('unused category is deleted and duplicate names are rejected', () async {
    final cat = (await categories.getAll()).first;
    await categories.deleteOrArchive(cat.id);
    expect((await categories.getAll()).length, 9);
    await expectLater(
      categories.add('Health', 'health', 1),
      throwsA(isA<AppException>()),
    );
  });

  test('last active category cannot be archived', () async {
    final all = await categories.getAll();
    for (final c in all.skip(1)) {
      await categories.archive(c.id);
    }
    await expectLater(
      categories.archive(all.first.id),
      throwsA(isA<AppException>()),
    );
  });

  test(
    'expense on 1 Dec is stored as UTC midnight and stays in December',
    () async {
      final cat = (await categories.getAll()).first;
      await expenses.add(
        amountPaisa: 100,
        categoryId: cat.id,
        spentOn: DateTime(2026, 12, 1),
      );
      final raw = await db
          .customSelect('SELECT spent_on FROM expenses')
          .map((r) => r.read<int>('spent_on'))
          .getSingle();
      expect(raw, DateTime.utc(2026, 12, 1).millisecondsSinceEpoch ~/ 1000);
      const dec = YearMonth(2026, 12);
      const nov = YearMonth(2026, 11);
      expect(
        (await expenses.watchInRange(dec.start, dec.endExclusive).first).length,
        1,
      );
      expect(
        await expenses.watchInRange(nov.start, nov.endExclusive).first,
        isEmpty,
      );
    },
  );

  test('update changes name, icon and color', () async {
    final cat = (await categories.getAll()).first;
    await categories.update(
      cat.id,
      name: 'Eating out',
      iconKey: 'other',
      paletteIndex: 5,
    );
    final updated = await categories.getById(cat.id);
    expect(updated!.name, 'Eating out');
    expect(updated.iconKey, 'other');
    expect(updated.paletteIndex, 5);
  });

  test('adding an archived name restores it, case-insensitively', () async {
    final cat = (await categories.getAll()).first;
    await expenses.add(
      amountPaisa: 100,
      categoryId: cat.id,
      spentOn: DateTime(2026, 11, 5),
    );
    await categories.deleteOrArchive(cat.id);
    await categories.add(cat.name.toUpperCase(), 'other', 7);
    final all = await categories.getAll();
    expect(all.length, 10);
    final restored = all.firstWhere((c) => c.id == cat.id);
    expect(restored.archived, isFalse);
    expect(restored.iconKey, 'other');
    expect(restored.paletteIndex, 7);
  });

  test('active duplicate names are rejected case-insensitively', () async {
    await expectLater(
      categories.add('hEaLtH', 'health', 1),
      throwsA(isA<AppException>()),
    );
  });

  test('discretionary range excludes salary-linked expenses', () async {
    final cat = (await categories.getAll()).first;
    await db
        .into(db.salaryRuns)
        .insert(
          SalaryRunsCompanion.insert(
            year: 2026,
            month: 12,
            status: SalaryRunStatus.confirmed,
          ),
        );
    await expenses.add(
      amountPaisa: 100,
      categoryId: cat.id,
      spentOn: DateTime(2026, 12, 1),
      salaryRunId: 1,
    );
    await expenses.add(
      amountPaisa: 200,
      categoryId: cat.id,
      spentOn: DateTime(2026, 12, 2),
    );
    final start = DateTime(2026, 12);
    final end = DateTime(2027);
    expect((await expenses.watchInRange(start, end).first).length, 2);
    final discretionary = await expenses
        .watchDiscretionaryInRange(start, end)
        .first;
    expect(discretionary.map((e) => e.expense.amountPaisa), [200]);
  });
}
