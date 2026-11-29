import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';

void main() {
  late AppDatabase db;
  late AllocationRuleRepository rules;
  late int categoryId;
  late int potId;
  late int holdingId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    rules = AllocationRuleRepository(db);
    categoryId = (await CategoryRepository(db).getAll()).first.id;
    potId = (await SavingsRepository(
      db,
    ).getActiveWithBalances()).single.account.id;
    holdingId = await InvestmentRepository(db).addHolding(
      const HoldingInput(name: 'Index fund', category: HoldingCategory.etf),
    );
  });

  tearDown(() => db.close());

  AllocationRuleInput fixed(AllocationKind kind, int target) =>
      AllocationRuleInput(
        name: 'Rule',
        kind: kind,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100000,
        targetId: target,
      );

  test('add writes only the matching target column', () async {
    final bill = await rules.add(fixed(AllocationKind.bill, categoryId));
    final saving = await rules.add(fixed(AllocationKind.savings, potId));
    final invest = await rules.add(fixed(AllocationKind.investment, holdingId));

    final b = (await rules.getById(bill))!;
    expect(b.targetCategoryId, categoryId);
    expect(b.targetSavingsAccountId, isNull);
    expect(b.targetHoldingId, isNull);
    final s = (await rules.getById(saving))!;
    expect(s.targetSavingsAccountId, potId);
    expect(s.targetCategoryId, isNull);
    expect(s.targetHoldingId, isNull);
    final i = (await rules.getById(invest))!;
    expect(i.targetHoldingId, holdingId);
    expect(i.targetCategoryId, isNull);
    expect(i.targetSavingsAccountId, isNull);
    expect([b.sortOrder, s.sortOrder, i.sortOrder], [0, 1, 2]);
  });

  test('update switches target column when the kind changes', () async {
    final id = await rules.add(fixed(AllocationKind.bill, categoryId));
    await rules.update(id, fixed(AllocationKind.savings, potId));
    final rule = (await rules.getById(id))!;
    expect(rule.kind, AllocationKind.savings);
    expect(rule.targetSavingsAccountId, potId);
    expect(rule.targetCategoryId, isNull);
  });

  test('percent rules store basis points only', () async {
    final id = await rules.add(
      AllocationRuleInput(
        name: 'Save',
        kind: AllocationKind.savings,
        amountType: AllocationAmountType.percentOfSalary,
        percentBasisPoints: 1250,
        targetId: potId,
      ),
    );
    final rule = (await rules.getById(id))!;
    expect(rule.percentBasisPoints, 1250);
    expect(rule.fixedAmountPaisa, isNull);
  });

  test('inconsistent amounts are rejected', () async {
    await expectLater(
      rules.add(
        AllocationRuleInput(
          name: 'Bad',
          kind: AllocationKind.bill,
          amountType: AllocationAmountType.fixed,
          fixedAmountPaisa: 100,
          percentBasisPoints: 1000,
          targetId: categoryId,
        ),
      ),
      throwsA(isA<AppException>()),
    );
    await expectLater(
      rules.add(
        AllocationRuleInput(
          name: 'Bad',
          kind: AllocationKind.bill,
          amountType: AllocationAmountType.percentOfSalary,
          percentBasisPoints: 0,
          targetId: categoryId,
        ),
      ),
      throwsA(isA<AppException>()),
    );
  });

  test('archived or missing targets are rejected', () async {
    final extra = await InvestmentRepository(db).addHolding(
      const HoldingInput(name: 'Old', category: HoldingCategory.stock),
    );
    await db.customStatement('UPDATE holdings SET archived = 1 WHERE id = ?', [
      extra,
    ]);
    await expectLater(
      rules.add(fixed(AllocationKind.investment, extra)),
      throwsA(
        isA<AppException>().having(
          (e) => e.message,
          'message',
          'Choose a holding',
        ),
      ),
    );
    await expectLater(
      rules.add(fixed(AllocationKind.savings, 9999)),
      throwsA(isA<AppException>()),
    );
  });

  test('getActiveTargets excludes archived items', () async {
    await db.customStatement('UPDATE holdings SET archived = 1');
    final targets = await rules.getActiveTargets();
    expect(targets.holdings, isEmpty);
    expect(targets.pots.keys, [potId]);
    expect(targets.categories, isNotEmpty);
  });

  test('setActive toggles and getActive filters', () async {
    final id = await rules.add(fixed(AllocationKind.bill, categoryId));
    await rules.setActive(id, false);
    expect(await rules.getActive(), isEmpty);
    await rules.setActive(id, true);
    expect(await rules.getActive(), hasLength(1));
  });

  test('delete removes the rule', () async {
    final id = await rules.add(fixed(AllocationKind.bill, categoryId));
    await rules.delete(id);
    expect(await rules.getById(id), isNull);
  });
}
