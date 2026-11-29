import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/ui/expenses/expense_editor_sheet.dart';
import 'package:kharcha/ui/theme/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() async {
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
  }

  Future<void> pumpSheet(WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<Clock>.value(value: const Clock()),
          Provider<CategoryRepository>.value(value: CategoryRepository(db)),
          Provider<ExpenseRepository>.value(value: ExpenseRepository(db)),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(body: ExpenseEditorSheet()),
        ),
      ),
    );
    await settle(tester);
  }

  FilledButton saveButton(WidgetTester tester) =>
      tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Save'));

  testWidgets('save is disabled when amount is empty', (tester) async {
    await pumpSheet(tester);
    expect(saveButton(tester).onPressed, isNull);
  });

  testWidgets('entering amount and category saves an expense', (tester) async {
    await pumpSheet(tester);
    await tester.enterText(find.byType(TextFormField), '250');
    await tester.pump();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Food'));
    await tester.pump();
    expect(saveButton(tester).onPressed, isNotNull);
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    final saved = await tester.runAsync(
      () => ExpenseRepository(db).watchRecent(5).first,
    );
    expect(saved!.length, 1);
    expect(saved.single.expense.amountPaisa, 25000);
    expect(saved.single.category.name, 'Food');
  });
}
