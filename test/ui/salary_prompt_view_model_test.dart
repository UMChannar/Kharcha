import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/ui/salary/salary_prompt_view_model.dart';

class _FakeClock extends Clock {
  _FakeClock(this.current);

  final DateTime current;

  @override
  DateTime now() => current;
}

void main() {
  late AppDatabase db;
  late SettingsRepository settings;
  late SalaryRepository salary;
  late SalaryPromptViewModel vm;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    settings = SettingsRepository(db, clock: _FakeClock(DateTime(2027, 2, 3)));
    salary = SalaryRepository(
      db,
      expenses: ExpenseRepository(db),
      savings: SavingsRepository(db),
      investments: InvestmentRepository(db),
      settings: settings,
    );
    vm = SalaryPromptViewModel(
      salary: salary,
      clock: _FakeClock(DateTime(2027, 2, 3)),
    );
  });

  tearDown(() => db.close());

  Future<void> setUpTracking() => settings.save(
    const SalarySettings(salaryDay: 1, trackingStart: YearMonth(2026, 12)),
  );

  test('asks about the oldest pending month first', () async {
    await setUpTracking();
    expect(await vm.nextMonthToPrompt(), const YearMonth(2026, 12));
  });

  test('nothing to ask before tracking is set up', () async {
    expect(await vm.nextMonthToPrompt(), isNull);
  });

  test('snoozing silences the prompt for the session', () async {
    await setUpTracking();
    vm.snoozeForSession();
    expect(await vm.nextMonthToPrompt(), isNull);
  });

  test('never asks while a prompt is already showing', () async {
    await setUpTracking();
    vm.isShowing = true;
    expect(await vm.nextMonthToPrompt(), isNull);
  });

  test('moves on to the next month once one is skipped', () async {
    await setUpTracking();
    await salary.skip(const YearMonth(2026, 12));
    expect(await vm.nextMonthToPrompt(), const YearMonth(2027, 1));
  });
}
