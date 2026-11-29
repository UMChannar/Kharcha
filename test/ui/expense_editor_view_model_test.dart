import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/ui/expenses/expense_editor_view_model.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test(
    'editing an expense with an archived category keeps it selected',
    () async {
      final categories = CategoryRepository(db);
      final expenses = ExpenseRepository(db);
      final cat = (await categories.getAll()).first;
      await expenses.add(
        amountPaisa: 100,
        categoryId: cat.id,
        spentOn: DateTime(2026, 11, 5),
      );
      await categories.deleteOrArchive(cat.id);
      final existing = (await expenses.latest())!.expense;

      final vm = ExpenseEditorViewModel(
        expenseRepo: expenses,
        categoryRepo: categories,
        clock: const Clock(),
        existing: existing,
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(vm.categories.any((c) => c.id == cat.id), isTrue);
      expect(vm.categoryId, cat.id);
      vm.dispose();
    },
  );

  test('disposing while a save is in flight does not throw', () async {
    final categories = CategoryRepository(db);
    final vm = ExpenseEditorViewModel(
      expenseRepo: ExpenseRepository(db),
      categoryRepo: categories,
      clock: const Clock(),
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
    vm.setAmount(1000);
    final saving = vm.save();
    vm.dispose();
    expect(await saving, isTrue);
  });
}
