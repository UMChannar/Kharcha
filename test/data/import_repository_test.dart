import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/import/portfolio_xlsx_parser.dart';
import 'package:kharcha/data/repositories/import_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/import_planner.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/import_plan.dart';
import 'package:kharcha/domain/models/parsed_portfolio.dart';
import 'package:kharcha/domain/models/record_source.dart';
import 'package:kharcha/domain/portfolio_calculator.dart';

import '../support/portfolio_2026_workbook.dart';

void main() {
  late AppDatabase db;
  late InvestmentRepository investments;
  late ImportRepository imports;
  late ParsedPortfolio parsed;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    investments = InvestmentRepository(db);
    imports = ImportRepository(db);
    parsed = PortfolioXlsxParser.parse(buildPortfolio2026Workbook());
  });

  tearDown(() => db.close());

  Future<ImportPlan> plan() async =>
      ImportPlanner.plan(parsed, await investments.getPortfolioData());

  test('apply creates holdings with imported records', () async {
    expect(await imports.hasImportedData(), isFalse);
    final result = await imports.apply(await plan());
    expect(result.holdingsCreated, 7);
    expect(result.contributions, 18);
    expect(result.dividends, 9);
    expect(result.valuations, 5);
    expect(result.previousRecordsReplaced, 0);
    expect(await imports.hasImportedData(), isTrue);

    final data = await investments.getPortfolioData();
    expect(data.holdings, hasLength(7));
    expect(
      data.contributions.every((c) => c.source == RecordSource.import),
      isTrue,
    );
    final summary = PortfolioCalculator.summary(data);
    expect(summary.totalInvestedPaisa, 8600000);
    expect(summary.totalDividendsPaisa, 94000);
    expect(summary.largest!.holding.name, 'Beta Pension PF');
    expect(
      data.holdings.firstWhere((h) => h.name == 'PSX — Alpha ETF').category,
      HoldingCategory.etf,
    );
  });

  test('importing again replaces only imported records', () async {
    await imports.apply(await plan());
    final gama = (await investments.getPortfolioData()).holdings.firstWhere(
      (h) => h.name == 'GAMA',
    );
    await investments.addContribution(
      holdingId: gama.id,
      amountPaisa: 1000,
      contributedOn: DateTime(2026, 1, 5),
    );
    await investments.addContribution(
      holdingId: gama.id,
      amountPaisa: 2000,
      contributedOn: DateTime(2026, 1, 6),
      source: RecordSource.salary,
    );

    final second = await imports.apply(await plan());
    expect(second.previousRecordsReplaced, 27);
    expect(second.holdingsCreated, 0);
    expect(second.contributions, 18);
    expect(second.dividends, 9);
    expect(second.valuations, 0);

    final data = await investments.getPortfolioData();
    expect(data.holdings, hasLength(7));
    expect(data.contributions, hasLength(20));
    expect(
      data.contributions.where((c) => c.source == RecordSource.manual),
      hasLength(1),
    );
    expect(
      data.contributions.where((c) => c.source == RecordSource.salary),
      hasLength(1),
    );
  });

  test('an archived target is restored', () async {
    final id = await investments.addHolding(
      const HoldingInput(name: 'DLTA', category: HoldingCategory.stock),
    );
    await investments.addContribution(
      holdingId: id,
      amountPaisa: 100,
      contributedOn: DateTime(2020, 1, 1),
    );
    await investments.removeHolding(id);

    final result = await imports.apply(await plan());
    expect(result.holdingsRestored, 1);
    expect(result.holdingsCreated, 6);
    final dlta = (await investments.getPortfolioData()).holdings.firstWhere(
      (h) => h.id == id,
    );
    expect(dlta.archived, isFalse);
  });

  test('an existing month-end value is not overwritten', () async {
    await investments.setValuation(const YearMonth(2026, 6), 999);
    final result = await imports.apply(await plan());
    expect(result.valuations, 4);
    expect(await investments.getValuation(const YearMonth(2026, 6)), 999);
    expect(await investments.getValuation(const YearMonth(2026, 7)), 3880000);
  });

  test('"create new" reuses a holding that now has the same name', () async {
    final stale = await plan();
    final id = await investments.addHolding(
      const HoldingInput(name: 'thta', category: HoldingCategory.other),
    );
    final result = await imports.apply(stale);
    expect(result.holdingsCreated, 6);
    final data = await investments.getPortfolioData();
    expect(data.holdings, hasLength(7));
    expect(data.contributions.any((c) => c.holdingId == id), isTrue);
  });
}
