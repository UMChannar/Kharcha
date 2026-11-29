import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/allocation_calculator.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/record_source.dart';
import 'package:kharcha/domain/models/salary_draft.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/domain/salary_already_processed_exception.dart';

class _FailingInvestments extends InvestmentRepository {
  _FailingInvestments(super.db);

  @override
  Future<int> addContribution({
    required int holdingId,
    required int amountPaisa,
    required DateTime contributedOn,
    String? note,
    RecordSource source = RecordSource.manual,
    int? salaryRunId,
  }) => throw const AppException('boom');
}

class _FakeClock extends Clock {
  @override
  DateTime now() => DateTime(2026, 12, 4, 9);
}

void main() {
  const december = YearMonth(2026, 12);

  late AppDatabase db;
  late AllocationRuleRepository rules;
  late SettingsRepository settings;
  late SavingsRepository savings;
  late InvestmentRepository investments;
  late SalaryRepository salary;
  late int holdingId;
  late int potId;

  SalaryRepository build(InvestmentRepository inv) => SalaryRepository(
    db,
    expenses: ExpenseRepository(db),
    savings: savings,
    investments: inv,
    settings: settings,
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    rules = AllocationRuleRepository(db);
    settings = SettingsRepository(db, clock: _FakeClock());
    savings = SavingsRepository(db);
    investments = InvestmentRepository(db);
    salary = build(investments);

    final bills = (await CategoryRepository(
      db,
    ).getAll()).firstWhere((c) => c.name == 'Bills & Utilities');
    potId = (await savings.getActiveWithBalances()).single.account.id;
    holdingId = await investments.addHolding(
      const HoldingInput(
        name: 'SIP fund',
        category: HoldingCategory.mutualFund,
      ),
    );
    await rules.add(
      AllocationRuleInput(
        name: 'Rent',
        kind: AllocationKind.bill,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 800000,
        targetId: bills.id,
      ),
    );
    await rules.add(
      AllocationRuleInput(
        name: 'Save',
        kind: AllocationKind.savings,
        amountType: AllocationAmountType.percentOfSalary,
        percentBasisPoints: 1000,
        targetId: potId,
      ),
    );
    await rules.add(
      AllocationRuleInput(
        name: 'SIP',
        kind: AllocationKind.investment,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 850000,
        targetId: holdingId,
      ),
    );
  });

  tearDown(() => db.close());

  Future<SalaryDraft> draft({YearMonth month = december}) async {
    return AllocationCalculator.buildDraft(
      month: month,
      salaryDate: DateTime(month.year, month.month, 1),
      salaryPaisa: 15000000,
      rules: await rules.getActive(),
      targets: await rules.getActiveTargets(),
    );
  }

  Future<List<int>> counts() async => [
    (await db.select(db.salaryRuns).get()).length,
    (await db.select(db.expenses).get()).length,
    (await db.select(db.savingsEntries).get()).length,
    (await db.select(db.investmentContributions).get()).length,
  ];

  test('confirm records the run and every linked record', () async {
    final runId = await salary.confirm(await draft());

    final runs = await db.select(db.salaryRuns).get();
    expect(runs, hasLength(1));
    expect(runs.single.id, runId);
    expect(runs.single.status, SalaryRunStatus.confirmed);
    expect(runs.single.salaryPaisa, 15000000);

    final expense = (await db.select(db.expenses).get()).single;
    expect(expense.salaryRunId, runId);
    expect(expense.amountPaisa, 800000);
    expect(expense.spentOn, DateTime(2026, 12, 1));

    final entry = (await db.select(db.savingsEntries).get()).single;
    expect(entry.salaryRunId, runId);
    expect(entry.amountPaisa, 1500000);
    expect(await savings.getBalance(potId), 1500000);

    final contribution =
        (await db.select(db.investmentContributions).get()).single;
    expect(contribution.salaryRunId, runId);
    expect(contribution.source, RecordSource.salary);
    expect(contribution.holdingId, holdingId);

    final summary = (await salary.getRunSummaries()).single;
    expect(summary.allocatedPaisa, 3150000);
    expect(summary.spendingMoneyPaisa, 11850000);
    expect(summary.month, december);
  });

  test('confirming the same month twice is rejected', () async {
    await salary.confirm(await draft());
    await expectLater(
      salary.confirm(await draft()),
      throwsA(isA<SalaryAlreadyProcessedException>()),
    );
    expect(await counts(), [1, 1, 1, 1]);
  });

  test('skip then confirm throws and skipped run has no salary', () async {
    await salary.skip(december);
    final run = (await db.select(db.salaryRuns).get()).single;
    expect(run.status, SalaryRunStatus.skipped);
    expect(run.salaryPaisa, isNull);
    await expectLater(
      salary.confirm(await draft()),
      throwsA(isA<SalaryAlreadyProcessedException>()),
    );
    expect(await counts(), [1, 0, 0, 0]);
    expect((await salary.getRunSummaries()).single.spendingMoneyPaisa, isNull);
  });

  test('a failing line rolls back the run and earlier lines', () async {
    final failing = build(_FailingInvestments(db));
    await expectLater(
      failing.confirm(await draft()),
      throwsA(isA<AppException>()),
    );
    expect(await counts(), [0, 0, 0, 0]);
  });

  test(
    'a target removed after the draft blocks confirm and writes nothing',
    () async {
      final d = await draft();
      await db.customStatement('UPDATE holdings SET archived = 1');
      await expectLater(salary.confirm(d), throwsA(isA<AppException>()));
      expect(await counts(), [0, 0, 0, 0]);
    },
  );

  test('deleting a linked expense lowers allocated', () async {
    await salary.confirm(await draft());
    await ExpenseRepository(db)
        .delete((await db.select(db.expenses).get()).single.id);
    expect((await salary.getRunSummaries()).single.allocatedPaisa, 2350000);
  });

  test('pendingMonths honours settings and runs', () async {
    expect(await salary.pendingMonths(DateTime(2026, 12, 4)), isEmpty);
    await settings.save(
      const SalarySettings(salaryDay: 1, trackingStart: december),
    );
    expect(await salary.pendingMonths(DateTime(2027, 1, 4)), [
      december,
      const YearMonth(2027, 1),
    ]);
    await salary.skip(december);
    expect(await salary.pendingMonths(DateTime(2027, 1, 4)), [
      const YearMonth(2027, 1),
    ]);
  });

  test('lastConfirmedSalaryPaisa ignores skipped months', () async {
    expect(await salary.lastConfirmedSalaryPaisa(), isNull);
    await salary.confirm(await draft());
    await salary.skip(const YearMonth(2027, 1));
    expect(await salary.lastConfirmedSalaryPaisa(), 15000000);
  });

  test('rollback also works over a background-isolate connection', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final dir = await Directory.systemTemp.createTemp('kharcha_isolate');
    final remote = AppDatabase(
      NativeDatabase.createInBackground(File('${dir.path}/test.db')),
    );
    addTearDown(() async {
      await remote.close();
      await dir.delete(recursive: true);
    });
    final remoteRules = AllocationRuleRepository(remote);
    final remoteSavings = SavingsRepository(remote);
    final bills = (await CategoryRepository(remote).getAll()).first;
    final pot = (await remoteSavings.getActiveWithBalances()).single.account;
    final holding = await InvestmentRepository(remote).addHolding(
      const HoldingInput(name: 'Fund', category: HoldingCategory.etf),
    );
    for (final input in [
      AllocationRuleInput(
        name: 'Rent',
        kind: AllocationKind.bill,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 800000,
        targetId: bills.id,
      ),
      AllocationRuleInput(
        name: 'Save',
        kind: AllocationKind.savings,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100000,
        targetId: pot.id,
      ),
      AllocationRuleInput(
        name: 'SIP',
        kind: AllocationKind.investment,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100000,
        targetId: holding,
      ),
    ]) {
      await remoteRules.add(input);
    }
    final failing = SalaryRepository(
      remote,
      expenses: ExpenseRepository(remote),
      savings: remoteSavings,
      investments: _FailingInvestments(remote),
      settings: SettingsRepository(remote, clock: _FakeClock()),
    );
    final draft = AllocationCalculator.buildDraft(
      month: december,
      salaryDate: DateTime(2026, 12, 1),
      salaryPaisa: 15000000,
      rules: await remoteRules.getActive(),
      targets: await remoteRules.getActiveTargets(),
    );

    await expectLater(failing.confirm(draft), throwsA(isA<AppException>()));

    expect(await remote.select(remote.salaryRuns).get(), isEmpty);
    expect(await remote.select(remote.expenses).get(), isEmpty);
    expect(await remote.select(remote.savingsEntries).get(), isEmpty);
  });
}
