import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';

void main() {
  late AppDatabase db;
  late CategoryRepository categories;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    categories = CategoryRepository(db);
  });

  tearDown(() => db.close());

  test('accent-insensitive-case duplicates are rejected', () async {
    await categories.add('Café', 'other', 0);
    await expectLater(
      categories.add('CAFÉ', 'other', 0),
      throwsA(
        isA<AppException>().having(
          (e) => e.message,
          'message',
          contains('already exists'),
        ),
      ),
    );
  });

  test('renaming to an archived name mentions archived', () async {
    final all = await categories.getAll();
    final food = all.firstWhere((c) => c.name == 'Food');
    final other = all.firstWhere((c) => c.name != 'Food');
    await ExpenseRepository(db).add(
      amountPaisa: 100,
      categoryId: food.id,
      spentOn: DateTime(2026, 11, 1),
    );
    await categories.deleteOrArchive(food.id);
    await expectLater(
      categories.update(
        other.id,
        name: 'Food',
        iconKey: other.iconKey,
        paletteIndex: other.paletteIndex,
      ),
      throwsA(
        isA<AppException>().having(
          (e) => e.message,
          'message',
          contains('archived'),
        ),
      ),
    );
  });

  test(
    're-adding an archived category restores it with new spelling',
    () async {
      final food = (await categories.getAll()).firstWhere(
        (c) => c.name == 'Food',
      );
      await ExpenseRepository(db).add(
        amountPaisa: 100,
        categoryId: food.id,
        spentOn: DateTime(2026, 11, 1),
      );
      await categories.deleteOrArchive(food.id);
      await categories.add('FOOD', 'other', 1);
      final restored = await categories.getById(food.id);
      expect(restored!.archived, isFalse);
      expect(restored.name, 'FOOD');
    },
  );

  test('removing a category used by a rule archives it', () async {
    final cat = (await categories.getAll()).first;
    await AllocationRuleRepository(db).add(
      AllocationRuleInput(
        name: 'Rent',
        kind: AllocationKind.bill,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100,
        targetId: cat.id,
      ),
    );
    await categories.deleteOrArchive(cat.id);
    expect((await categories.getById(cat.id))!.archived, isTrue);
  });
}
