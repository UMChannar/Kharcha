import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/import_holding_plan.dart';
import 'package:kharcha/domain/models/import_plan.dart';
import 'package:kharcha/domain/models/parsed_amount.dart';
import 'package:kharcha/domain/models/parsed_holding.dart';
import 'package:kharcha/domain/models/parsed_portfolio.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/record_source.dart';

/// Decides what an import would do against the data already in the app.
/// Pure: nothing is written here.
class ImportPlanner {
  const ImportPlanner._();

  static ImportPlan plan(
    ParsedPortfolio parsed,
    PortfolioData existing, {
    Map<String, int?> overrides = const {},
  }) {
    final byId = {for (final h in existing.holdings) h.id: h};
    final holdingPlans = <ImportHoldingPlan>[];
    for (final holding in parsed.holdings) {
      final invested = _sum(parsed.contributions, holding.name);
      final dividends = _sum(parsed.dividends, holding.name);
      final exact = existing.holdings
          .where((h) => NameRules.same(h.name, holding.name))
          .firstOrNull;
      final Holding? target;
      if (exact != null) {
        target = exact;
      } else if (overrides.containsKey(holding.name)) {
        target = byId[overrides[holding.name]];
      } else {
        target = _suggest(holding, existing.holdings);
      }
      holdingPlans.add(
        ImportHoldingPlan(
          parsed: holding,
          investedPaisa: invested,
          dividendsPaisa: dividends,
          targetHoldingId: target?.id,
          targetName: target?.name,
          targetArchived: target?.archived ?? false,
          locked: exact != null,
        ),
      );
    }

    final existingMonths = {
      for (final v in existing.valuations) YearMonth(v.year, v.month),
    };
    final toWrite = <YearMonth, int>{};
    final kept = <YearMonth>[];
    for (final entry in parsed.valuations.entries) {
      if (existingMonths.contains(entry.key)) {
        kept.add(entry.key);
      } else {
        toWrite[entry.key] = entry.value;
      }
    }

    final previous =
        existing.contributions
            .where((c) => c.source == RecordSource.import)
            .length +
        existing.dividends.where((d) => d.source == RecordSource.import).length;

    return ImportPlan(
      holdings: holdingPlans,
      contributions: parsed.contributions,
      dividends: parsed.dividends,
      valuationsToWrite: toWrite,
      valuationsKept: kept..sort(),
      previousImportCount: previous,
      warnings: [
        ...parsed.warnings,
        ..._overlapWarnings(parsed, holdingPlans, existing),
      ],
      totalInvestedPaisa: parsed.contributions.fold(0, (a, c) => a + c.paisa),
      totalDividendsPaisa: parsed.dividends.fold(0, (a, d) => a + d.paisa),
    );
  }

  static int _sum(List<ParsedAmount> items, String name) =>
      items.where((i) => i.holdingName == name).fold(0, (a, i) => a + i.paisa);

  static Holding? _suggest(ParsedHolding parsed, List<Holding> existing) {
    final key = NameRules.looseKey(parsed.name);
    final matches = existing.where((h) {
      final other = NameRules.looseKey(h.name);
      if (other == key) {
        return true;
      }
      final shorter = key.length < other.length ? key : other;
      return shorter.length >= 3 &&
          (key.endsWith(other) || other.endsWith(key));
    }).toList();
    return matches.length == 1 ? matches.first : null;
  }

  static List<String> _overlapWarnings(
    ParsedPortfolio parsed,
    List<ImportHoldingPlan> plans,
    PortfolioData existing,
  ) {
    final warnings = <String>[];
    for (final plan in plans) {
      final id = plan.targetHoldingId;
      if (id == null) {
        continue;
      }
      final name = plan.parsed.name;
      final fileContributionMonths = {
        for (final c in parsed.contributions.where(
          (c) => c.holdingName == name,
        ))
          YearMonth.fromDate(c.date),
      };
      final fileDividendMonths = {
        for (final d in parsed.dividends.where((d) => d.holdingName == name))
          YearMonth.fromDate(d.date),
      };
      final count =
          existing.contributions
              .where(
                (c) =>
                    c.holdingId == id &&
                    c.source != RecordSource.import &&
                    fileContributionMonths.contains(
                      YearMonth.fromDate(c.contributedOn),
                    ),
              )
              .length +
          existing.dividends
              .where(
                (d) =>
                    d.holdingId == id &&
                    d.source != RecordSource.import &&
                    fileDividendMonths.contains(
                      YearMonth.fromDate(d.receivedOn),
                    ),
              )
              .length;
      if (count > 0) {
        warnings.add(
          "'${plan.targetName}' already has $count records in months that are "
          'also in the file. They will be kept, so those months may count '
          'twice.',
        );
      }
    }
    return warnings;
  }
}
