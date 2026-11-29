import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/salary_draft.dart';
import 'package:kharcha/domain/models/salary_draft_line.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/ui/home/home_view_model.dart';

class _FakeClock extends Clock {
  _FakeClock(this.current);

  DateTime current;

  @override
  DateTime now() => current;
}

class _FailingExpenses extends ExpenseRepository {
  _FailingExpenses(super.db);

  @override
  Stream<List<ExpenseWithCategory>> watchInRange(
    DateTime start,
    DateTime endExclusive,
  ) => Stream.error(Exception('boom'));

  @override
  Stream<List<ExpenseWithCategory>> watchRecent(int limit) =>
      Stream.error(Exception('boom'));
}

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  SalaryRepository salaryRepo() => SalaryRepository(
    db,
    expenses: ExpenseRepository(db),
    savings: SavingsRepository(db),
    investments: InvestmentRepository(db),
    settings: SettingsRepository(db, clock: _FakeClock(DateTime(2026, 12, 1))),
  );

  Future<void> pause() =>
      Future<void>.delayed(const Duration(milliseconds: 50));

  test('month total follows the clock after refreshIfMonthChanged', () async {
    final cat = (await CategoryRepository(db).getAll()).first;
    final repo = ExpenseRepository(db);
    await repo.add(
      amountPaisa: 100,
      categoryId: cat.id,
      spentOn: DateTime(2026, 11, 30),
    );
    await repo.add(
      amountPaisa: 700,
      categoryId: cat.id,
      spentOn: DateTime(2026, 12, 1),
    );
    final clock = _FakeClock(DateTime(2026, 11, 30, 10));
    final vm = HomeViewModel(
      expenses: repo,
      savings: SavingsRepository(db),
      investments: InvestmentRepository(db),
      salary: salaryRepo(),
      settings: SettingsRepository(
        db,
        clock: _FakeClock(DateTime(2026, 12, 1)),
      ),
      clock: clock,
    );
    await pause();
    expect(vm.monthTotalPaisa, 100);

    vm.refreshIfMonthChanged();
    await pause();
    expect(vm.monthTotalPaisa, 100);

    clock.current = DateTime(2026, 12, 1, 8);
    vm.refreshIfMonthChanged();
    await pause();
    expect(vm.monthTotalPaisa, 700);
    vm.dispose();
  });

  test('a first-load error stops loading and exposes the message', () async {
    final vm = HomeViewModel(
      expenses: _FailingExpenses(db),
      savings: SavingsRepository(db),
      investments: InvestmentRepository(db),
      salary: salaryRepo(),
      settings: SettingsRepository(
        db,
        clock: _FakeClock(DateTime(2026, 12, 1)),
      ),
      clock: _FakeClock(DateTime(2026, 11, 30)),
    );
    await pause();
    expect(vm.isLoading, isFalse);
    expect(vm.errorMessage, isNotNull);
    vm.dispose();
  });

  test('saved total and portfolio glance follow their streams', () async {
    final savings = SavingsRepository(db);
    final investments = InvestmentRepository(db);
    final vm = HomeViewModel(
      expenses: ExpenseRepository(db),
      savings: savings,
      investments: investments,
      salary: salaryRepo(),
      settings: SettingsRepository(
        db,
        clock: _FakeClock(DateTime(2026, 12, 1)),
      ),
      clock: _FakeClock(DateTime(2026, 11, 29)),
    );
    await pause();
    expect(vm.totalSavedPaisa, 0);
    expect(vm.portfolio.latestValuePaisa, isNull);

    final pot = (await savings.getActiveWithBalances()).single.account;
    await savings.addEntry(
      accountId: pot.id,
      kind: SavingsEntryKind.deposit,
      amountPaisa: 500000,
      entryDate: DateTime(2026, 11, 3),
    );
    final holdingId = await investments.addHolding(
      const HoldingInput(name: 'Alpha ETF', category: HoldingCategory.etf),
    );
    await investments.addContribution(
      holdingId: holdingId,
      amountPaisa: 1000000,
      contributedOn: DateTime(2026, 10, 1),
    );
    await investments.setValuation(const YearMonth(2026, 10), 1100000);
    await pause();

    expect(vm.totalSavedPaisa, 500000);
    expect(vm.portfolio.totalInvestedPaisa, 1000000);
    expect(vm.portfolio.latestValuePaisa, 1100000);
    expect(vm.portfolio.latestProfitLossPaisa, 100000);
    vm.dispose();
  });

  test('spending money left excludes salary-linked bills', () async {
    final settings = SettingsRepository(
      db,
      clock: _FakeClock(DateTime(2026, 12, 1)),
    );
    final expenses = ExpenseRepository(db);
    final salary = salaryRepo();
    final cat = (await CategoryRepository(db).getAll()).first;
    await salary.confirm(
      SalaryDraft(
        month: const YearMonth(2026, 12),
        salaryDate: DateTime(2026, 12, 1),
        salaryPaisa: 15000000,
        lines: [
          SalaryDraftLine(
            ruleId: 1,
            name: 'Rent',
            kind: AllocationKind.bill,
            targetId: cat.id,
            targetLabel: cat.name,
            percentBasisPoints: null,
            amountPaisa: 3150000,
            included: true,
          ),
        ],
      ),
    );
    await expenses.add(
      amountPaisa: 200000,
      categoryId: cat.id,
      spentOn: DateTime(2026, 12, 2),
    );
    final vm = HomeViewModel(
      expenses: expenses,
      savings: SavingsRepository(db),
      investments: InvestmentRepository(db),
      salary: salary,
      settings: settings,
      clock: _FakeClock(DateTime(2026, 12, 3)),
    );
    await pause();
    expect(vm.spendingMoneyPaisa, 11850000);
    expect(vm.discretionarySpentPaisa, 200000);
    expect(vm.leftPaisa, 11650000);
    expect(vm.monthTotalPaisa, 3350000);
    vm.dispose();
  });

  test('spending money is null until the salary is confirmed', () async {
    final vm = HomeViewModel(
      expenses: ExpenseRepository(db),
      savings: SavingsRepository(db),
      investments: InvestmentRepository(db),
      salary: salaryRepo(),
      settings: SettingsRepository(
        db,
        clock: _FakeClock(DateTime(2026, 12, 1)),
      ),
      clock: _FakeClock(DateTime(2026, 12, 3)),
    );
    await pause();
    expect(vm.spendingMoneyPaisa, isNull);
    expect(vm.leftPaisa, isNull);
    vm.dispose();
  });

  test('pending month appears once tracking is set up', () async {
    final settings = SettingsRepository(
      db,
      clock: _FakeClock(DateTime(2026, 12, 1)),
    );
    final vm = HomeViewModel(
      expenses: ExpenseRepository(db),
      savings: SavingsRepository(db),
      investments: InvestmentRepository(db),
      salary: salaryRepo(),
      settings: settings,
      clock: _FakeClock(DateTime(2026, 12, 1)),
    );
    await pause();
    expect(vm.pendingMonth, isNull);

    await settings.save(
      const SalarySettings(salaryDay: 1, trackingStart: YearMonth(2026, 12)),
    );
    await pause();
    expect(vm.pendingMonth, const YearMonth(2026, 12));
    vm.dispose();
  });
}
