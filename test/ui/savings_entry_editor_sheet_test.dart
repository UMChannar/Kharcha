import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/ui/savings/savings_entry_editor_sheet.dart';
import 'package:kharcha/ui/theme/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  late AppDatabase db;
  late SavingsRepository savings;
  late int potId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    savings = SavingsRepository(db);
  });
  tearDown(() async {
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
  }

  testWidgets('withdrawing more than the balance shows an error', (
    tester,
  ) async {
    await tester.runAsync(() async {
      potId = (await savings.getActiveWithBalances()).single.account.id;
      await savings.addEntry(
        accountId: potId,
        kind: SavingsEntryKind.deposit,
        amountPaisa: 10000,
        entryDate: DateTime(2026, 11, 1),
      );
    });
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<Clock>.value(value: const Clock()),
          Provider<SavingsRepository>.value(value: savings),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: SavingsEntryEditorSheet(
              accountId: potId,
              kind: SavingsEntryKind.withdrawal,
            ),
          ),
        ),
      ),
    );
    await settle(tester);

    await tester.enterText(find.byType(TextFormField), '500');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await settle(tester);
    await tester.pump();

    expect(find.text('Not enough in this pot'), findsOneWidget);
    final balance = await tester.runAsync(() => savings.getBalance(potId));
    expect(balance, 10000);
  });
}
