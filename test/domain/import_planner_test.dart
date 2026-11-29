import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/import/portfolio_xlsx_parser.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/import_planner.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/parsed_portfolio.dart';
import 'package:kharcha/domain/models/record_source.dart';

import '../support/portfolio_2026_workbook.dart';

void main() {
  late AppDatabase db;
  late InvestmentRepository repo;
  late ParsedPortfolio parsed;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = InvestmentRepository(db);
    parsed = PortfolioXlsxParser.parse(buildPortfolio2026Workbook());
  });

  tearDown(() => db.close());

  Future<int> holding(String name) => repo.addHolding(
    HoldingInput(name: name, category: HoldingCategory.stock),
  );

  test('an exact name match is locked to the existing holding', () async {
    final id = await holding('gama');
    final plan = ImportPlanner.plan(parsed, await repo.getPortfolioData());
    final gama = plan.holdings.firstWhere((h) => h.parsed.name == 'GAMA');
    expect(gama.locked, isTrue);
    expect(gama.targetHoldingId, id);
    final dlta = plan.holdings.firstWhere((h) => h.parsed.name == 'DLTA');
    expect(dlta.targetHoldingId, isNull);
  });

  test(
    'a near name is suggested but not locked, and can be overridden',
    () async {
      final id = await holding('Alpha ETF');
      final data = await repo.getPortfolioData();
      final plan = ImportPlanner.plan(parsed, data);
      final alpha = plan.holdings.first;
      expect(alpha.locked, isFalse);
      expect(alpha.targetHoldingId, id);

      final overridden = ImportPlanner.plan(
        parsed,
        data,
        overrides: {'PSX — Alpha ETF': null},
      );
      expect(overridden.holdings.first.targetHoldingId, isNull);
    },
  );

  test('an archived match is flagged', () async {
    final id = await holding('DLTA');
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 100,
      contributedOn: DateTime(2020, 1, 1),
    );
    await repo.removeHolding(id);
    final plan = ImportPlanner.plan(parsed, await repo.getPortfolioData());
    final dlta = plan.holdings.firstWhere((h) => h.parsed.name == 'DLTA');
    expect(dlta.targetArchived, isTrue);
  });

  test('existing month-end values are kept, not rewritten', () async {
    await repo.setValuation(const YearMonth(2026, 6), 1);
    final plan = ImportPlanner.plan(parsed, await repo.getPortfolioData());
    expect(plan.valuationsKept, [const YearMonth(2026, 6)]);
    expect(
      plan.valuationsToWrite.containsKey(const YearMonth(2026, 6)),
      isFalse,
    );
    expect(plan.valuationsToWrite, hasLength(4));
  });

  test(
    'a manual record in a month the file also has gives a warning',
    () async {
      final id = await holding('GAMA');
      await repo.addContribution(
        holdingId: id,
        amountPaisa: 500,
        contributedOn: DateTime(2026, 6, 15),
      );
      final plan = ImportPlanner.plan(parsed, await repo.getPortfolioData());
      expect(
        plan.warnings.any(
          (w) => w.contains("'GAMA' already has 1 records in months"),
        ),
        isTrue,
      );
    },
  );

  test('previousImportCount counts only imported records', () async {
    final id = await holding('GAMA');
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 500,
      contributedOn: DateTime(2026, 1, 1),
      source: RecordSource.import,
    );
    await repo.addDividend(
      holdingId: id,
      amountPaisa: 500,
      receivedOn: DateTime(2026, 1, 1),
      source: RecordSource.import,
    );
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 500,
      contributedOn: DateTime(2026, 2, 1),
    );
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 500,
      contributedOn: DateTime(2026, 3, 1),
      source: RecordSource.salary,
    );
    final plan = ImportPlanner.plan(parsed, await repo.getPortfolioData());
    expect(plan.previousImportCount, 2);
  });
}
