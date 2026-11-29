import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/record_source.dart';
import 'package:kharcha/domain/portfolio_calculator.dart';

const _names = [
  'Alpha ETF',
  'Beta Pension PF',
  'GAMA',
  'DLTA',
  'EPSN',
  'ZETA',
  'THTA',
];

Holding _holding(int index, {bool archived = false}) => Holding(
  id: index + 1,
  name: _names[index],
  category: index == 0
      ? HoldingCategory.etf
      : index == 1
      ? HoldingCategory.pensionFund
      : HoldingCategory.stock,
  sortOrder: index,
  archived: archived,
);

int _nextId = 1;

InvestmentContribution _contribution(
  int holdingIndex,
  DateTime date,
  int rupees,
) => InvestmentContribution(
  id: _nextId++,
  holdingId: holdingIndex + 1,
  amountPaisa: rupees * 100,
  contributedOn: date,
  source: RecordSource.manual,
  createdAt: DateTime(2026),
);

Dividend _dividend(int holdingIndex, DateTime date, int rupees) => Dividend(
  id: _nextId++,
  holdingId: holdingIndex + 1,
  amountPaisa: rupees * 100,
  receivedOn: date,
  source: RecordSource.manual,
  createdAt: DateTime(2026),
);

PortfolioValuation _valuation(int month, int rupees) => PortfolioValuation(
  id: month,
  year: 2026,
  month: month,
  valuePaisa: rupees * 100,
);

PortfolioData _fixture({List<Holding>? holdings}) {
  DateTime d(int month) => DateTime(2026, month);
  return PortfolioData(
    holdings: holdings ?? [for (var i = 0; i < 7; i++) _holding(i)],
    contributions: [
      _contribution(0, d(6), 5000),
      _contribution(0, d(7), 5000),
      _contribution(0, d(8), 5500),
      _contribution(0, d(9), 5500),
      _contribution(1, d(6), 6000),
      _contribution(1, d(7), 4000),
      _contribution(1, d(8), 10000),
      _contribution(1, d(9), 8000),
      _contribution(2, d(6), 7000),
      _contribution(2, d(7), 2500),
      _contribution(3, d(7), 3000),
      _contribution(3, d(8), 4000),
      _contribution(4, d(7), 2000),
      _contribution(4, d(9), 5000),
      _contribution(5, d(7), 2500),
      _contribution(5, d(8), 3500),
      _contribution(6, d(7), 3000),
      _contribution(6, d(9), 4500),
    ],
    dividends: [
      _dividend(0, d(7), 150),
      _dividend(2, d(8), 120),
      _dividend(2, d(11), 120),
      _dividend(3, d(8), 100),
      _dividend(3, d(11), 140),
      _dividend(4, d(11), 90),
      _dividend(5, d(10), 80),
      _dividend(5, d(11), 80),
      _dividend(6, d(10), 60),
    ],
    valuations: [
      _valuation(6, 18900),
      _valuation(7, 38800),
      _valuation(8, 64500),
      _valuation(9, 84200),
      _valuation(10, 88000),
    ],
  );
}

int _r(int rupees) => rupees * 100;

void main() {
  final data = _fixture();

  group('2026 year view', () {
    final view = PortfolioCalculator.yearView(2026, data);

    test('per-holding SIP totals', () {
      final totals = [for (final r in view.sipRows) r.amounts.totalPaisa];
      expect(totals, [
        _r(21000),
        _r(28000),
        _r(9500),
        _r(7000),
        _r(7000),
        _r(6000),
        _r(7500),
      ]);
      expect(view.sipTotals.totalPaisa, _r(86000));
      expect(view.sipRows.first.amounts.carriedInPaisa, 0);
    });

    test('performance months', () {
      final p = view.performance;
      expect(p[0].sipAddedPaisa, 0);
      expect(p[0].totalInvestedPaisa, 0);
      expect(p[0].returnFraction, isNull);
      expect(p[5].sipAddedPaisa, _r(18000));
      expect(p[5].totalInvestedPaisa, _r(18000));
      expect(p[5].valuePaisa, _r(18900));
      expect(p[5].profitLossPaisa, _r(900));
      expect(p[5].returnFraction, closeTo(0.05, 0.00001));
      expect(p[6].sipAddedPaisa, _r(22000));
      expect(p[6].totalInvestedPaisa, _r(40000));
      expect(p[6].profitLossPaisa, -_r(1200));
      expect(p[7].sipAddedPaisa, _r(23000));
      expect(p[7].totalInvestedPaisa, _r(63000));
      expect(p[7].profitLossPaisa, _r(1500));
      expect(p[8].sipAddedPaisa, _r(23000));
      expect(p[8].totalInvestedPaisa, _r(86000));
      expect(p[8].profitLossPaisa, -_r(1800));
      expect(p[8].returnFraction, closeTo(-0.02093, 0.00001));
      expect(p[9].sipAddedPaisa, 0);
      expect(p[9].profitLossPaisa, _r(2000));
      for (final m in [p[10], p[11]]) {
        expect(m.sipAddedPaisa, 0);
        expect(m.totalInvestedPaisa, _r(86000));
        expect(m.valuePaisa, isNull);
        expect(m.profitLossPaisa, isNull);
        expect(m.returnFraction, isNull);
      }
    });

    test('dividends by month and holding', () {
      final byMonth = [for (final p in view.performance) p.dividendsPaisa];
      expect(byMonth[6], _r(150));
      expect(byMonth[7], _r(220));
      expect(byMonth[9], _r(140));
      expect(byMonth[10], _r(430));
      expect(byMonth.fold(0, (a, b) => a + b), _r(940));
      final byHolding = [
        for (final r in view.dividendRows) r.amounts.totalPaisa,
      ];
      expect(byHolding, [
        _r(150),
        0,
        _r(240),
        _r(240),
        _r(90),
        _r(160),
        _r(60),
      ]);
    });

    test('year-end summary', () {
      expect(view.yearEnd.sipTotalPaisa, _r(86000));
      expect(view.yearEnd.totalInvestedPaisa, _r(86000));
      expect(view.yearEnd.decProfitLossPaisa, isNull);
      expect(view.yearEnd.decReturnFraction, isNull);
      expect(view.yearEnd.dividendsPaisa, _r(940));
    });
  });

  test('2027 view carries everything in', () {
    final view = PortfolioCalculator.yearView(2027, data);
    final sip2026 = PortfolioCalculator.yearView(2026, data).sipRows;
    for (var i = 0; i < 7; i++) {
      expect(
        view.sipRows[i].amounts.carriedInPaisa,
        sip2026[i].amounts.totalPaisa,
      );
      expect(view.sipRows[i].amounts.monthsPaisa.every((m) => m == 0), isTrue);
    }
    expect(
      view.performance.every((p) => p.totalInvestedPaisa == _r(86000)),
      isTrue,
    );
    expect(view.dividendTotals.totalPaisa, _r(940));
    expect(view.dividendRows.first.amounts.carriedInPaisa, _r(150));
    expect(view.yearEnd.dividendsPaisa, 0);
  });

  group('summary', () {
    test('portfolio figures', () {
      final s = PortfolioCalculator.summary(data);
      expect(s.totalInvestedPaisa, _r(86000));
      expect(s.holdingCount, 7);
      expect(s.largest!.holding.name, 'Beta Pension PF');
      expect(s.largest!.share, closeTo(0.32558, 0.00001));
      expect(s.totalDividendsPaisa, _r(940));
      expect(s.dividendYieldOnCost, closeTo(0.010930, 0.000001));
      expect(s.latestValuationMonth, const YearMonth(2026, 10));
      expect(s.latestValuePaisa, _r(88000));
      expect(s.latestProfitLossPaisa, _r(2000));
    });

    test('empty data never divides by zero', () {
      final s = PortfolioCalculator.summary(PortfolioData.empty);
      expect(s.totalInvestedPaisa, 0);
      expect(s.largest, isNull);
      expect(s.dividendYieldOnCost, 0);
      expect(s.latestValuationMonth, isNull);
      expect(s.rows, isEmpty);
    });

    test('archived holdings only count when they have records', () {
      final holdings = [
        for (var i = 0; i < 7; i++) _holding(i),
        const Holding(
          id: 99,
          name: 'Ghost',
          category: HoldingCategory.other,
          sortOrder: 99,
          archived: true,
        ),
        const Holding(
          id: 100,
          name: 'Old',
          category: HoldingCategory.other,
          sortOrder: 100,
          archived: true,
        ),
      ];
      final withOld = PortfolioData(
        holdings: holdings,
        contributions: [...data.contributions, _contributionFor(100, 1000)],
        dividends: data.dividends,
        valuations: data.valuations,
      );
      final s = PortfolioCalculator.summary(withOld);
      expect(s.rows.any((r) => r.holding.name == 'Ghost'), isFalse);
      expect(s.rows.any((r) => r.holding.name == 'Old'), isTrue);
      expect(s.holdingCount, 7);
      expect(s.totalInvestedPaisa, _r(87000));
    });
  });

  group('availableYears', () {
    test('runs from the earliest data to today', () {
      expect(PortfolioCalculator.availableYears(data, DateTime(2026, 11, 29)), [
        2026,
      ]);
      expect(PortfolioCalculator.availableYears(data, DateTime(2028, 1, 5)), [
        2026,
        2027,
        2028,
      ]);
    });

    test('empty data gives the current year', () {
      expect(
        PortfolioCalculator.availableYears(
          PortfolioData.empty,
          DateTime(2026, 11, 29),
        ),
        [2026],
      );
    });
  });
}

InvestmentContribution _contributionFor(int holdingId, int rupees) =>
    InvestmentContribution(
      id: _nextId++,
      holdingId: holdingId,
      amountPaisa: rupees * 100,
      contributedOn: DateTime(2026, 9),
      source: RecordSource.manual,
      createdAt: DateTime(2026),
    );
