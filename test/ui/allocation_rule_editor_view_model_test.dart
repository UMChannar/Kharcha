import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/ui/settings/allocation_rule_editor_view_model.dart';

void main() {
  late AppDatabase db;
  late AllocationRuleRepository rules;
  late int ruleId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    rules = AllocationRuleRepository(db);
    final investments = InvestmentRepository(db);
    final holdingId = await investments.addHolding(
      const HoldingInput(name: 'Index fund', category: HoldingCategory.etf),
    );
    ruleId = await rules.add(
      AllocationRuleInput(
        name: 'Invest',
        kind: AllocationKind.investment,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100000,
        targetId: holdingId,
      ),
    );
    await investments.removeHolding(holdingId);
  });

  tearDown(() => db.close());

  Future<AllocationRuleEditorViewModel> load() async {
    final vm = AllocationRuleEditorViewModel(rules: rules, ruleId: ruleId);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return vm;
  }

  test('removed target shows only under its own kind', () async {
    final vm = await load();
    expect(vm.kind, AllocationKind.investment);
    expect(vm.targetOptions.map((o) => o.value), ['Previous target (removed)']);

    vm.setKind(AllocationKind.savings);
    expect(
      vm.targetOptions.map((o) => o.value),
      isNot(contains('Previous target (removed)')),
    );

    vm.setKind(AllocationKind.investment);
    expect(vm.targetOptions.map((o) => o.value), ['Previous target (removed)']);
    vm.dispose();
  });

  test('switching to a kind with no targets leaves the list empty', () async {
    final savings = SavingsRepository(db);
    await savings.createAccount('Extra');
    final extra = (await savings.getActiveWithBalances()).firstWhere(
      (p) => p.account.name == 'Extra',
    );
    ruleId = await rules.add(
      AllocationRuleInput(
        name: 'Extra pot',
        kind: AllocationKind.savings,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100000,
        targetId: extra.account.id,
      ),
    );
    await savings.removeAccount(extra.account.id);

    final vm = await load();
    expect(
      vm.targetOptions.map((o) => o.value),
      contains('Previous target (removed)'),
    );
    vm.setKind(AllocationKind.investment);
    expect(vm.targetOptions, isEmpty);
    vm.dispose();
  });
}
