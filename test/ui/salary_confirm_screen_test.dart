import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/ui/salary/salary_confirm_screen.dart';
import 'package:kharcha/ui/salary/salary_prompt_gate.dart';
import 'package:kharcha/ui/salary/salary_prompt_result.dart';
import 'package:kharcha/ui/theme/app_theme.dart';
import 'package:provider/provider.dart';

class _FakeClock extends Clock {
  @override
  DateTime now() => DateTime(2026, 12, 4, 9);
}

void main() {
  late AppDatabase db;
  late SalaryRepository salary;
  late SettingsRepository settings;
  late AllocationRuleRepository rules;
  late RouteObserver<ModalRoute<Object?>> observer;
  SalaryPromptResult? result;

  setUp(() async {
    result = null;
    observer = RouteObserver<ModalRoute<Object?>>();
    db = AppDatabase(NativeDatabase.memory());
    settings = SettingsRepository(db, clock: _FakeClock());
    rules = AllocationRuleRepository(db);
    final savings = SavingsRepository(db);
    salary = SalaryRepository(
      db,
      expenses: ExpenseRepository(db),
      savings: savings,
      investments: InvestmentRepository(db),
      settings: settings,
    );
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> seed(WidgetTester tester, {bool tracking = false}) async {
    await tester.runAsync(() async {
      final bills = (await CategoryRepository(
        db,
      ).getAll()).firstWhere((c) => c.name == 'Bills & Utilities');
      final pot = (await SavingsRepository(
        db,
      ).getActiveWithBalances()).single.account;
      await settings.save(
        SalarySettings(
          salaryDay: 1,
          defaultSalaryPaisa: 15000000,
          trackingStart: tracking ? const YearMonth(2026, 12) : null,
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
          targetId: pot.id,
        ),
      );
    });
  }

  Widget app(Widget home) => MultiProvider(
    providers: [
      Provider<Clock>.value(value: _FakeClock()),
      Provider<SettingsRepository>.value(value: settings),
      Provider<AllocationRuleRepository>.value(value: rules),
      Provider<SalaryRepository>.value(value: salary),
      Provider<RouteObserver<ModalRoute<Object?>>>.value(value: observer),
    ],
    child: MaterialApp(
      theme: AppTheme.light(),
      navigatorObservers: [observer],
      home: home,
    ),
  );

  Widget launcher() => Builder(
    builder: (context) => Scaffold(
      body: Center(
        child: FilledButton(
          onPressed: () async {
            result = await Navigator.of(context).push<SalaryPromptResult>(
              MaterialPageRoute(
                fullscreenDialog: true,
                builder: (_) =>
                    const SalaryConfirmScreen(month: YearMonth(2026, 12)),
              ),
            );
          },
          child: const Text('open'),
        ),
      ),
    ),
  );

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await seed(tester);
    await tester.pumpWidget(app(launcher()));
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
  }

  testWidgets('shows pre-filled lines and spending money', (tester) async {
    await open(tester);

    expect(find.text('Salary for December 2026'), findsOneWidget);
    expect(find.text('(late)'), findsOneWidget);
    expect(find.text('Rent'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(find.text('10%'), findsOneWidget);
    expect(find.text('150000'), findsOneWidget);
    expect(find.text('8000'), findsOneWidget);
    expect(find.text('15000'), findsOneWidget);
    expect(find.text('+Rs 1,27,000'), findsWidgets);
  });

  testWidgets('changing the salary updates percent lines', (tester) async {
    await open(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Salary'),
      '100000',
    );
    await tester.pump();

    expect(find.text('10000'), findsOneWidget);
    expect(find.text('+Rs 82,000'), findsWidgets);
  });

  testWidgets('over-allocation blocks Confirm', (tester) async {
    await open(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Salary'),
      '5000',
    );
    await tester.pump();

    expect(find.textContaining('more than the salary'), findsOneWidget);
    final confirm = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Confirm'),
    );
    expect(confirm.onPressed, isNull);
  });

  testWidgets('Confirm records the salary and pops with confirmed', (
    tester,
  ) async {
    await open(tester);

    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);

    expect(result, SalaryPromptResult.confirmed);
    final runs = await tester.runAsync(() => salary.getRunSummaries());
    expect(runs, hasLength(1));
    expect(runs!.single.allocatedPaisa, 2300000);
  });

  testWidgets('Remind me later pops without recording', (tester) async {
    await open(tester);

    await tester.tap(find.text('Remind me later'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(result, SalaryPromptResult.remindLater);
    final runs = await tester.runAsync(() => salary.getRunSummaries());
    expect(runs, isEmpty);
  });

  testWidgets('Skip asks first and then records a skipped month', (
    tester,
  ) async {
    await open(tester);

    await tester.tap(find.text('Skip this month'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Skip December 2026?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Skip'));
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);

    expect(result, SalaryPromptResult.skipped);
    final runs = await tester.runAsync(() => salary.getRunSummaries());
    expect(runs!.single.run.salaryPaisa, isNull);
  });

  group('SalaryPromptGate', () {
    Widget gate() => const SalaryPromptGate(
      child: Scaffold(body: Center(child: Text('home'))),
    );

    testWidgets('prompts once when a month is pending', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await seed(tester, tracking: true);
      await tester.pumpWidget(app(gate()));
      await settle(tester);
      await tester.pump(const Duration(milliseconds: 400));
      await settle(tester);

      expect(find.byType(SalaryConfirmScreen), findsOneWidget);

      await tester.tap(find.text('Remind me later'));
      await tester.pumpAndSettle();
      await settle(tester);

      expect(find.byType(SalaryConfirmScreen), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('does not prompt when not set up', (tester) async {
      await seed(tester);
      await tester.pumpWidget(app(gate()));
      await settle(tester);

      expect(find.byType(SalaryConfirmScreen), findsNothing);
    });

    testWidgets('waits for other routes to close before prompting', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await seed(tester);
      late BuildContext homeContext;
      await tester.pumpWidget(
        app(
          SalaryPromptGate(
            child: Builder(
              builder: (context) {
                homeContext = context;
                return const Scaffold(body: Text('home'));
              },
            ),
          ),
        ),
      );
      await settle(tester);
      unawaited(
        Navigator.of(homeContext).push<void>(
          MaterialPageRoute(
            builder: (_) => const Scaffold(body: Text('other screen')),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.runAsync(
        () => settings.save(
          const SalarySettings(
            salaryDay: 1,
            trackingStart: YearMonth(2026, 12),
          ),
        ),
      );

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settle(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(SalaryConfirmScreen), findsNothing);
      expect(find.text('other screen'), findsOneWidget);

      Navigator.of(homeContext).pop();
      await tester.pump(const Duration(milliseconds: 400));
      await settle(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(SalaryConfirmScreen), findsOneWidget);
    });

    testWidgets('re-checks when a route above the gate is popped and respects '
        'snooze', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await seed(tester);
      late BuildContext homeContext;
      await tester.pumpWidget(
        app(
          SalaryPromptGate(
            child: Builder(
              builder: (context) {
                homeContext = context;
                return const Scaffold(body: Text('home'));
              },
            ),
          ),
        ),
      );
      await settle(tester);

      Future<void> pushOther() async {
        unawaited(
          Navigator.of(homeContext).push<void>(
            MaterialPageRoute(
              builder: (_) => const Scaffold(body: Text('other screen')),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 400));
      }

      Future<void> popOther() async {
        Navigator.of(homeContext).pop();
        await tester.pump(const Duration(milliseconds: 400));
        await settle(tester);
        await tester.pump(const Duration(milliseconds: 400));
      }

      await pushOther();
      await tester.runAsync(
        () => settings.save(
          const SalarySettings(
            salaryDay: 1,
            trackingStart: YearMonth(2026, 12),
          ),
        ),
      );
      await settle(tester);
      expect(find.byType(SalaryConfirmScreen), findsNothing);

      await popOther();
      expect(find.byType(SalaryConfirmScreen), findsOneWidget);

      await tester.tap(find.text('Remind me later'));
      await tester.pumpAndSettle();
      await settle(tester);
      expect(find.byType(SalaryConfirmScreen), findsNothing);

      await pushOther();
      await popOther();
      expect(find.byType(SalaryConfirmScreen), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('does not prompt while a dialog is open and prompts after it '
        'closes', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await seed(tester);
      late BuildContext homeContext;
      await tester.pumpWidget(
        app(
          SalaryPromptGate(
            child: Builder(
              builder: (context) {
                homeContext = context;
                return const Scaffold(body: Text('home'));
              },
            ),
          ),
        ),
      );
      await settle(tester);

      unawaited(
        showDialog<void>(
          context: homeContext,
          builder: (_) => const AlertDialog(content: Text('a dialog')),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.runAsync(
        () => settings.save(
          const SalarySettings(
            salaryDay: 1,
            trackingStart: YearMonth(2026, 12),
          ),
        ),
      );

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settle(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('a dialog'), findsOneWidget);
      expect(find.byType(SalaryConfirmScreen), findsNothing);

      Navigator.of(homeContext).pop();
      await tester.pump(const Duration(milliseconds: 400));
      await settle(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('a dialog'), findsNothing);
      expect(find.byType(SalaryConfirmScreen), findsOneWidget);
    });
  });
}
