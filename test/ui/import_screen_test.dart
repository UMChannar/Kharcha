import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/import/xlsx_file_picker.dart';
import 'package:kharcha/data/repositories/import_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/import/import_screen.dart';
import 'package:kharcha/ui/import/widgets/import_holding_tile.dart';
import 'package:kharcha/ui/theme/app_theme.dart';
import 'package:provider/provider.dart';

import '../support/portfolio_2026_workbook.dart';

class _FakePicker extends XlsxFilePicker {
  const _FakePicker(this.bytes);

  final Uint8List bytes;

  @override
  Future<Uint8List?> pick() async => bytes;
}

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pump();
  }

  Future<void> open(WidgetTester tester, Uint8List bytes) async {
    tester.view.physicalSize = const Size(800, 6000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<XlsxFilePicker>.value(value: _FakePicker(bytes)),
          Provider<ImportRepository>.value(value: ImportRepository(db)),
          Provider<InvestmentRepository>.value(value: InvestmentRepository(db)),
        ],
        child: MaterialApp(theme: AppTheme.light(), home: const ImportScreen()),
      ),
    );
  }

  testWidgets('choose, preview and import the workbook', (tester) async {
    await open(tester, buildPortfolio2026Workbook());

    await tester.tap(find.widgetWithText(FilledButton, 'Choose file'));
    await settle(tester);

    expect(find.text('Rs 86,000'), findsOneWidget);
    expect(find.text('Rs 940'), findsOneWidget);
    expect(find.byType(ImportHoldingTile), findsNWidgets(7));

    await tester.scrollUntilVisible(
      find.widgetWithText(FilledButton, 'Import'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Import'));
    await settle(tester);

    expect(find.text('Import complete'), findsOneWidget);
    final rows = await tester.runAsync(
      () => db.select(db.investmentContributions).get(),
    );
    expect(rows, hasLength(18));
  });

  testWidgets('a file that is not a workbook shows an error', (tester) async {
    await open(tester, Uint8List.fromList(List.filled(64, 9)));

    await tester.tap(find.widgetWithText(FilledButton, 'Choose file'));
    await settle(tester);

    expect(find.byType(ErrorBanner), findsOneWidget);
    expect(find.textContaining("isn't an Excel workbook"), findsOneWidget);
  });
}
