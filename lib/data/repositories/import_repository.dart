import 'package:drift/drift.dart';
import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/import_plan.dart';
import 'package:kharcha/domain/models/import_result.dart';
import 'package:kharcha/domain/models/record_source.dart';

class ImportRepository {
  ImportRepository(this._db);

  final AppDatabase _db;

  /// Replaces earlier imported records and writes the plan in one transaction.
  /// Records added by hand or on salary day are never touched.
  Future<ImportResult> apply(ImportPlan plan) {
    return _db.transaction(() async {
      final replaced =
          await (_db.delete(
            _db.investmentContributions,
          )..where((c) => c.source.equalsValue(RecordSource.import))).go() +
          await (_db.delete(
            _db.dividends,
          )..where((d) => d.source.equalsValue(RecordSource.import))).go();

      final idsByName = <String, int>{};
      var created = 0;
      var restored = 0;
      var nextOrder = await _nextSortOrder();
      for (final item in plan.holdings) {
        final all = await _db.select(_db.holdings).get();
        Holding? target;
        final targetId = item.targetHoldingId;
        if (targetId != null) {
          target = all.where((h) => h.id == targetId).firstOrNull;
        }
        target ??= all
            .where((h) => NameRules.same(h.name, item.parsed.name))
            .firstOrNull;
        if (target != null) {
          if (target.archived) {
            await (_db.update(_db.holdings)
                  ..where((h) => h.id.equals(target!.id)))
                .write(const HoldingsCompanion(archived: Value(false)));
            restored++;
          }
          idsByName[item.parsed.name] = target.id;
          continue;
        }
        final id = await _db
            .into(_db.holdings)
            .insert(
              HoldingsCompanion.insert(
                name: NameRules.validate(item.parsed.name, maxLength: 60),
                category: item.parsed.category,
                sortOrder: Value(nextOrder++),
              ),
            );
        idsByName[item.parsed.name] = id;
        created++;
      }

      final contributions = [
        for (final c in plan.contributions)
          if (idsByName[c.holdingName] != null)
            InvestmentContributionsCompanion.insert(
              holdingId: idsByName[c.holdingName]!,
              amountPaisa: c.paisa,
              contributedOn: c.date,
              source: RecordSource.import,
            ),
      ];
      final dividends = [
        for (final d in plan.dividends)
          if (idsByName[d.holdingName] != null)
            DividendsCompanion.insert(
              holdingId: idsByName[d.holdingName]!,
              amountPaisa: d.paisa,
              receivedOn: d.date,
              source: RecordSource.import,
            ),
      ];
      final existingMonths = {
        for (final v in await _db.select(_db.portfolioValuations).get())
          (v.year, v.month),
      };
      final valuations = [
        for (final entry in plan.valuationsToWrite.entries)
          if (!existingMonths.contains((entry.key.year, entry.key.month)))
            PortfolioValuationsCompanion.insert(
              year: entry.key.year,
              month: entry.key.month,
              valuePaisa: entry.value,
            ),
      ];
      await _db.batch((b) {
        b.insertAll(_db.investmentContributions, contributions);
        b.insertAll(_db.dividends, dividends);
        b.insertAll(
          _db.portfolioValuations,
          valuations,
          mode: InsertMode.insertOrIgnore,
        );
      });

      return ImportResult(
        holdingsCreated: created,
        holdingsRestored: restored,
        contributions: contributions.length,
        dividends: dividends.length,
        valuations: valuations.length,
        previousRecordsReplaced: replaced,
      );
    });
  }

  Future<bool> hasImportedData() async {
    final contribution =
        await (_db.select(_db.investmentContributions)
              ..where((c) => c.source.equalsValue(RecordSource.import))
              ..limit(1))
            .get();
    if (contribution.isNotEmpty) {
      return true;
    }
    final dividend =
        await (_db.select(_db.dividends)
              ..where((d) => d.source.equalsValue(RecordSource.import))
              ..limit(1))
            .get();
    return dividend.isNotEmpty;
  }

  Future<int> _nextSortOrder() async {
    final all = await _db.select(_db.holdings).get();
    return all.isEmpty
        ? 0
        : all.map((h) => h.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
  }
}
