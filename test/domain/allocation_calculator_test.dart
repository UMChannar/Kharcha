import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/allocation_calculator.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_targets.dart';
import 'package:kharcha/domain/models/salary_draft.dart';

AllocationRule rule(
  int id,
  AllocationKind kind, {
  String? name,
  AllocationAmountType type = AllocationAmountType.fixed,
  int? fixed,
  int? bp,
  int? category,
  int? pot,
  int? holding,
  bool active = true,
  int sortOrder = 0,
}) => AllocationRule(
  id: id,
  name: name ?? 'Rule $id',
  kind: kind,
  amountType: type,
  fixedAmountPaisa: fixed,
  percentBasisPoints: bp,
  targetCategoryId: category,
  targetSavingsAccountId: pot,
  targetHoldingId: holding,
  active: active,
  sortOrder: sortOrder,
);

const targets = AllocationTargets(
  categories: {1: 'Bills & Utilities'},
  pots: {2: 'Savings'},
  holdings: {3: 'Index fund'},
);

SalaryDraft build(List<AllocationRule> rules, {int? salary = 15000000}) =>
    AllocationCalculator.buildDraft(
      month: const YearMonth(2026, 12),
      salaryDate: DateTime(2026, 12, 1),
      salaryPaisa: salary,
      rules: rules,
      targets: targets,
    );

void main() {
  final bill = rule(1, AllocationKind.bill, fixed: 800000, category: 1);
  final saving = rule(
    2,
    AllocationKind.savings,
    type: AllocationAmountType.percentOfSalary,
    bp: 1000,
    pot: 2,
  );
  final sip = rule(3, AllocationKind.investment, fixed: 850000, holding: 3);

  test('computes fixed and percent amounts', () {
    final draft = build([bill, saving, sip]);
    expect(draft.lines.map((l) => l.amountPaisa), [800000, 1500000, 850000]);
    expect(draft.allocatedPaisa, 3150000);
    expect(draft.spendingMoneyPaisa, 11850000);
  });

  test('skips inactive rules and orders by kind then sort order', () {
    final draft = build([
      sip,
      rule(4, AllocationKind.bill, fixed: 100, category: 1, active: false),
      rule(5, AllocationKind.bill, fixed: 100, category: 1, sortOrder: 1),
      saving,
      bill,
    ]);
    expect(draft.lines.map((l) => l.ruleId), [1, 5, 2, 3]);
  });

  test('unavailable target starts unticked', () {
    final draft = build([
      rule(1, AllocationKind.bill, fixed: 100, category: 99),
    ]);
    expect(draft.lines.single.included, isFalse);
    expect(draft.lines.single.targetAvailable, isFalse);
    expect(draft.allocatedPaisa, 0);
  });

  test('withSalary recomputes percent lines but keeps manual edits', () {
    var draft = build([saving, bill]);
    draft = AllocationCalculator.withSalary(draft, 10000000);
    expect(draft.lines[1].amountPaisa, 1000000);
    expect(draft.lines[0].amountPaisa, 800000);

    draft = AllocationCalculator.withLineAmount(draft, 1, 2000000);
    draft = AllocationCalculator.withSalary(draft, 20000000);
    expect(draft.lines[1].amountPaisa, 2000000);
    expect(draft.lines[1].manuallyEdited, isTrue);
  });

  test('unticked lines do not count', () {
    var draft = build([bill, saving]);
    draft = AllocationCalculator.withLineIncluded(draft, 0, false);
    expect(draft.allocatedPaisa, 1500000);
  });

  group('validate', () {
    test('valid draft has no problems', () {
      expect(
        AllocationCalculator.validate(build([bill, saving, sip])),
        isEmpty,
      );
      expect(AllocationCalculator.validate(build([])), isEmpty);
    });

    test('missing salary', () {
      expect(AllocationCalculator.validate(build([], salary: null)), [
        "Enter this month's salary",
      ]);
    });

    test('removed target', () {
      final draft = AllocationCalculator.withLineIncluded(
        build([
          rule(1, AllocationKind.bill, name: 'Rent', fixed: 100, category: 99),
        ]),
        0,
        true,
      );
      expect(AllocationCalculator.validate(draft), [
        '"Rent" points to something that was removed. '
            'Edit the rule or untick it.',
      ]);
    });

    test('zero amount', () {
      final draft = AllocationCalculator.withLineAmount(build([bill]), 0, 0);
      expect(AllocationCalculator.validate(draft), [
        'Enter an amount for "Rule 1" or untick it',
      ]);
    });

    test('over-allocation', () {
      final draft = AllocationCalculator.withLineAmount(
        build([bill]),
        0,
        20000000,
      );
      expect(AllocationCalculator.validate(draft), [
        'Allocations are Rs 50,000 more than the salary',
      ]);
    });
  });
}
