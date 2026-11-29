import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/holding_summary_row.dart';
import 'package:kharcha/domain/models/holding_year_row.dart';
import 'package:kharcha/domain/models/performance_month_row.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/domain/models/portfolio_year_view.dart';
import 'package:kharcha/domain/models/year_amounts.dart';
import 'package:kharcha/domain/models/year_end_summary.dart';

/// Pure functions that derive every portfolio figure from stored facts.
class PortfolioCalculator {
  const PortfolioCalculator._();

  static PortfolioYearView yearView(int year, PortfolioData data) {
    final contributions = [
      for (final c in data.contributions)
        (c.holdingId, c.contributedOn, c.amountPaisa),
    ];
    final dividends = [
      for (final d in data.dividends)
        (d.holdingId, d.receivedOn, d.amountPaisa),
    ];
    final sipRows = _holdingRows(year, data.holdings, contributions);
    final dividendRows = _holdingRows(year, data.holdings, dividends);

    final valuations = {
      for (final v in data.valuations) YearMonth(v.year, v.month): v.valuePaisa,
    };
    final performance = <PerformanceMonthRow>[];
    for (var m = 1; m <= 12; m++) {
      final month = YearMonth(year, m);
      final sipAdded = _sum(contributions.where((c) => month.contains(c.$2)));
      final invested = _sum(
        contributions.where((c) => c.$2.isBefore(month.endExclusive)),
      );
      final value = valuations[month];
      final profitLoss = value == null ? null : value - invested;
      performance.add(
        PerformanceMonthRow(
          month: month,
          sipAddedPaisa: sipAdded,
          totalInvestedPaisa: invested,
          valuePaisa: value,
          profitLossPaisa: profitLoss,
          returnFraction: profitLoss == null || invested == 0
              ? null
              : profitLoss / invested,
          dividendsPaisa: _sum(dividends.where((d) => month.contains(d.$2))),
        ),
      );
    }
    final december = performance.last;
    return PortfolioYearView(
      year: year,
      sipRows: sipRows,
      sipTotals: _totals(sipRows),
      performance: performance,
      yearEnd: YearEndSummary(
        sipTotalPaisa: performance.fold(0, (a, p) => a + p.sipAddedPaisa),
        totalInvestedPaisa: december.totalInvestedPaisa,
        decProfitLossPaisa: december.profitLossPaisa,
        decReturnFraction: december.returnFraction,
        dividendsPaisa: performance.fold(0, (a, p) => a + p.dividendsPaisa),
      ),
      dividendRows: dividendRows,
      dividendTotals: _totals(dividendRows),
    );
  }

  static PortfolioSummary summary(PortfolioData data) {
    final investedBy = <int, int>{};
    for (final c in data.contributions) {
      investedBy[c.holdingId] = (investedBy[c.holdingId] ?? 0) + c.amountPaisa;
    }
    final dividendsBy = <int, int>{};
    for (final d in data.dividends) {
      dividendsBy[d.holdingId] =
          (dividendsBy[d.holdingId] ?? 0) + d.amountPaisa;
    }
    final totalInvested = investedBy.values.fold(0, (a, b) => a + b);
    final totalDividends = dividendsBy.values.fold(0, (a, b) => a + b);

    final rows = [
      for (final h in _ordered(data.holdings))
        if (!h.archived || (investedBy[h.id] ?? 0) > 0)
          HoldingSummaryRow(
            holding: h,
            investedPaisa: investedBy[h.id] ?? 0,
            share: totalInvested == 0
                ? 0
                : (investedBy[h.id] ?? 0) / totalInvested,
            dividendsPaisa: dividendsBy[h.id] ?? 0,
          ),
    ];
    HoldingSummaryRow? largest;
    if (totalInvested > 0) {
      for (final row in rows) {
        if (largest == null || row.investedPaisa > largest.investedPaisa) {
          largest = row;
        }
      }
    }

    PortfolioValuation? latest;
    for (final v in data.valuations) {
      if (latest == null ||
          YearMonth(
                v.year,
                v.month,
              ).compareTo(YearMonth(latest.year, latest.month)) >
              0) {
        latest = v;
      }
    }
    int? latestProfitLoss;
    if (latest != null) {
      final end = YearMonth(latest.year, latest.month).endExclusive;
      final invested = data.contributions
          .where((c) => c.contributedOn.isBefore(end))
          .fold(0, (a, c) => a + c.amountPaisa);
      latestProfitLoss = latest.valuePaisa - invested;
    }
    return PortfolioSummary(
      rows: rows,
      totalInvestedPaisa: totalInvested,
      holdingCount: data.holdings.where((h) => !h.archived).length,
      largest: largest,
      totalDividendsPaisa: totalDividends,
      dividendYieldOnCost: totalInvested == 0
          ? 0
          : totalDividends / totalInvested,
      latestValuationMonth: latest == null
          ? null
          : YearMonth(latest.year, latest.month),
      latestValuePaisa: latest?.valuePaisa,
      latestProfitLossPaisa: latestProfitLoss,
    );
  }

  static List<int> availableYears(PortfolioData data, DateTime today) {
    final years = <int>[
      for (final c in data.contributions) c.contributedOn.year,
      for (final d in data.dividends) d.receivedOn.year,
      for (final v in data.valuations) v.year,
    ];
    if (years.isEmpty) {
      return [today.year];
    }
    final first = years.reduce((a, b) => a < b ? a : b);
    if (first > today.year) {
      return [today.year];
    }
    return [for (var y = first; y <= today.year; y++) y];
  }

  static List<Holding> _ordered(List<Holding> holdings) {
    return [...holdings]..sort((a, b) {
      final byOrder = a.sortOrder.compareTo(b.sortOrder);
      return byOrder != 0 ? byOrder : a.id.compareTo(b.id);
    });
  }

  static int _sum(Iterable<(int, DateTime, int)> items) =>
      items.fold(0, (a, i) => a + i.$3);

  static List<HoldingYearRow> _holdingRows(
    int year,
    List<Holding> holdings,
    List<(int, DateTime, int)> items,
  ) {
    final rows = <HoldingYearRow>[];
    for (final h in _ordered(holdings)) {
      final mine = items.where((i) => i.$1 == h.id).toList();
      final amounts = YearAmounts(
        carriedInPaisa: _sum(mine.where((i) => i.$2.isBefore(DateTime(year)))),
        monthsPaisa: [
          for (var m = 1; m <= 12; m++)
            _sum(
              mine.where((i) => YearMonth.fromDate(i.$2) == YearMonth(year, m)),
            ),
        ],
      );
      if (!h.archived || amounts.totalPaisa != 0) {
        rows.add(HoldingYearRow(holding: h, amounts: amounts));
      }
    }
    return rows;
  }

  static YearAmounts _totals(List<HoldingYearRow> rows) {
    return YearAmounts(
      carriedInPaisa: rows.fold(0, (a, r) => a + r.amounts.carriedInPaisa),
      monthsPaisa: [
        for (var m = 0; m < 12; m++)
          rows.fold(0, (a, r) => a + r.amounts.monthsPaisa[m]),
      ],
    );
  }
}
