import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/import/portfolio_xlsx_parser.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/parsed_amount.dart';

import '../support/portfolio_2026_workbook.dart';
import '../support/xlsx_fixture_builder.dart';

int _sum(List<ParsedAmount> items) => items.fold(0, (a, i) => a + i.paisa);

void main() {
  test('reads the 2026 layout', () {
    final parsed = PortfolioXlsxParser.parse(buildPortfolio2026Workbook());

    expect(parsed.errors, isEmpty);
    expect(parsed.canImport, isTrue);
    expect(parsed.sheetsRead, ['2026', '2027']);
    expect(parsed.holdings.map((h) => h.name), [
      'PSX — Alpha ETF',
      'Beta Pension PF',
      'GAMA',
      'DLTA',
      'EPSN',
      'ZETA',
      'THTA',
    ]);
    expect(parsed.holdings.map((h) => h.category), [
      HoldingCategory.etf,
      HoldingCategory.pensionFund,
      HoldingCategory.stock,
      HoldingCategory.stock,
      HoldingCategory.stock,
      HoldingCategory.stock,
      HoldingCategory.stock,
    ]);
    expect(
      parsed.warnings.where((w) => w.contains('by position')),
      hasLength(1),
    );
    expect(
      parsed.warnings.single,
      "'Beta Pension PF' matched to 'Beta Pension Fund' by position.",
    );

    expect(parsed.contributions, hasLength(18));
    expect(_sum(parsed.contributions), 8600000);
    final alphaJune = parsed.contributions.firstWhere(
      (c) => c.holdingName == 'PSX — Alpha ETF' && c.date.month == 6,
    );
    expect(alphaJune.paisa, 500000);
    expect(alphaJune.date, DateTime(2026, 6, 1));

    expect(parsed.dividends, hasLength(9));
    expect(_sum(parsed.dividends), 94000);
    final thta = parsed.dividends.firstWhere((d) => d.holdingName == 'THTA');
    expect(thta.paisa, 6000);
    expect(thta.date, DateTime(2026, 10, 1));

    expect(parsed.valuations, {
      const YearMonth(2026, 6): 1890000,
      const YearMonth(2026, 7): 3880000,
      const YearMonth(2026, 8): 6450000,
      const YearMonth(2026, 9): 8420000,
      const YearMonth(2026, 10): 8800000,
    });
  });

  test('uncached dividend names map by position with warnings', () {
    final parsed = PortfolioXlsxParser.parse(
      buildPortfolio2026Workbook(dividendNamesCached: false),
    );
    expect(parsed.canImport, isTrue);
    expect(_sum(parsed.dividends), 94000);
    expect(parsed.holdings, hasLength(7));
    expect(
      parsed.warnings.where((w) => w.startsWith('Dividend row')),
      hasLength(6),
    );
  });

  test('an opening value becomes a contribution on 31 December', () {
    final parsed = PortfolioXlsxParser.parse(
      buildPortfolio2026Workbook(initialAlpha: 5000),
    );
    final opening = parsed.contributions.firstWhere(
      (c) => c.date == DateTime(2025, 12, 31),
    );
    expect(opening.paisa, 500000);
    expect(opening.holdingName, 'PSX — Alpha ETF');
    expect(parsed.contributions, hasLength(19));
  });

  test('no year sheets is an error', () {
    final book = XlsxFixtureBuilder();
    book.addSheet('Summary').text('A1', 'hello');
    final parsed = PortfolioXlsxParser.parse(book.build());
    expect(parsed.canImport, isFalse);
    expect(parsed.errors.single, contains('no year sheets'));
  });

  test('year sheets without trackers is an error', () {
    final book = XlsxFixtureBuilder();
    book.addSheet('2026').text('A1', 'hello');
    final parsed = PortfolioXlsxParser.parse(book.build());
    expect(parsed.canImport, isFalse);
    expect(parsed.errors.single, 'No investment trackers found in this file.');
  });

  test('corrupt bytes return an error instead of throwing', () {
    final parsed = PortfolioXlsxParser.parse(
      Uint8List.fromList(List.filled(32, 3)),
    );
    expect(parsed.canImport, isFalse);
    expect(parsed.errors.single, contains("isn't an Excel workbook"));
  });

  Uint8List monthHeaderWorkbook() {
    final book = XlsxFixtureBuilder();
    final s = book.addSheet('2026');
    s.text('A1', 'Monthly SIP Tracker');
    s.text('A2', 'Fund Name');
    s.text('B2', 'Jun');
    s.text('C2', 'Market Value');
    s.text('D2', 'Decrease');
    s.text('E2', 'Sept');
    s.text('F2', 'December');
    s.text('A3', 'GAMA');
    s.number('B3', 100);
    s.number('C3', 999);
    s.number('D3', 888);
    s.text('E3', '1,500');
    s.text('F3', 'abc');
    s.text('A4', 'DLTA');
    s.text('B4', '-500');
    s.text('E4', '0');
    return book.build();
  }

  test('only real month names are month columns', () {
    final parsed = PortfolioXlsxParser.parse(monthHeaderWorkbook());
    expect(
      parsed.contributions.map((c) => (c.holdingName, c.date.month, c.paisa)),
      [('GAMA', 6, 10000), ('GAMA', 9, 150000)],
    );
  });

  test('text in a money cell that is not an amount warns', () {
    final parsed = PortfolioXlsxParser.parse(monthHeaderWorkbook());
    expect(
      parsed.warnings,
      contains("Skipped 'abc' in 2026 GAMA dec: not a valid amount."),
    );
    expect(parsed.warnings, contains('Skipped a negative amount.'));
    expect(parsed.warnings.where((w) => w.contains("'0'")), isEmpty);
  });

  test('position warning is skipped when the row imports nothing', () {
    final book = XlsxFixtureBuilder();
    final s = book.addSheet('2026');
    s.text('A1', 'Monthly SIP Tracker');
    s.text('A2', 'Fund Name');
    s.text('B2', 'Jul');
    s.text('A3', 'GAMA');
    s.number('B3', 100);
    s.text('A5', 'Monthly Dividend Tracker');
    s.text('A6', 'Fund Name');
    s.text('B6', 'Jul');
    s.number('B7', 5);
    s.number('C7', 1);
    final parsed = PortfolioXlsxParser.parse(book.build());
    expect(parsed.dividends, hasLength(1));
    expect(
      parsed.warnings.where((w) => w.startsWith('Dividend row')),
      hasLength(1),
    );

    final empty = XlsxFixtureBuilder();
    final e = empty.addSheet('2026');
    e.text('A1', 'Monthly SIP Tracker');
    e.text('A2', 'Fund Name');
    e.text('B2', 'Jul');
    e.text('A3', 'GAMA');
    e.number('B3', 100);
    e.text('A5', 'Monthly Dividend Tracker');
    e.text('A6', 'Fund Name');
    e.text('B6', 'Jul');
    e.text('C7', 'x');
    final none = PortfolioXlsxParser.parse(empty.build());
    expect(none.warnings.where((w) => w.startsWith('Dividend row')), isEmpty);
  });

  test('parseInBackground matches parse', () async {
    final bytes = buildPortfolio2026Workbook();
    final a = PortfolioXlsxParser.parse(bytes);
    final b = await PortfolioXlsxParser.parseInBackground(bytes);
    expect(_sum(b.contributions), _sum(a.contributions));
    expect(_sum(b.dividends), _sum(a.dividends));
    expect(b.holdings.length, a.holdings.length);
  });
}
