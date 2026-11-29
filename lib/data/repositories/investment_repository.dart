import 'dart:async';

import 'package:drift/drift.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/record_source.dart';

class InvestmentRepository {
  InvestmentRepository(this._db);

  final AppDatabase _db;

  Future<List<Holding>> _allHoldings() {
    return (_db.select(_db.holdings)..orderBy([
          (h) => OrderingTerm.asc(h.sortOrder),
          (h) => OrderingTerm.asc(h.id),
        ]))
        .get();
  }

  Future<List<Holding>> getActiveHoldings() async {
    return (await _allHoldings()).where((h) => !h.archived).toList();
  }

  Future<Holding?> getHolding(int id) {
    return (_db.select(
      _db.holdings,
    )..where((h) => h.id.equals(id))).getSingleOrNull();
  }

  Future<int> addHolding(HoldingInput input) {
    final name = NameRules.validate(input.name, maxLength: 60);
    return _db.transaction(() async {
      final all = await _allHoldings();
      final same = all.where((h) => NameRules.same(h.name, name)).toList();
      if (same.any((h) => !h.archived)) {
        throw const AppException('A holding with this name already exists');
      }
      if (same.isNotEmpty) {
        final id = same.first.id;
        await (_db.update(_db.holdings)..where((h) => h.id.equals(id))).write(
          HoldingsCompanion(
            name: Value(name),
            category: Value(input.category),
            notes: Value(_clean(input.notes)),
            archived: const Value(false),
          ),
        );
        return id;
      }
      final maxOrder = all.isEmpty
          ? -1
          : all.map((h) => h.sortOrder).reduce((a, b) => a > b ? a : b);
      return _db
          .into(_db.holdings)
          .insert(
            HoldingsCompanion.insert(
              name: name,
              category: input.category,
              notes: Value(_clean(input.notes)),
              sortOrder: Value(maxOrder + 1),
            ),
          );
    });
  }

  Future<void> updateHolding(int id, HoldingInput input) async {
    final name = NameRules.validate(input.name, maxLength: 60);
    await _db.transaction(() async {
      final clashes = (await _allHoldings()).where(
        (h) => h.id != id && NameRules.same(h.name, name),
      );
      if (clashes.any((h) => h.archived)) {
        throw const AppException('An archived holding already uses this name');
      }
      if (clashes.isNotEmpty) {
        throw const AppException('A holding with this name already exists');
      }
      await (_db.update(_db.holdings)..where((h) => h.id.equals(id))).write(
        HoldingsCompanion(
          name: Value(name),
          category: Value(input.category),
          notes: Value(_clean(input.notes)),
        ),
      );
    });
  }

  Future<void> removeHolding(int id) async {
    await _db.transaction(() async {
      final contributions =
          await (_db.select(_db.investmentContributions)
                ..where((c) => c.holdingId.equals(id))
                ..limit(1))
              .get();
      final dividends =
          await (_db.select(_db.dividends)
                ..where((d) => d.holdingId.equals(id))
                ..limit(1))
              .get();
      final usedByRule =
          await (_db.select(_db.allocationRules)
                ..where((r) => r.targetHoldingId.equals(id))
                ..limit(1))
              .get();
      if (contributions.isNotEmpty ||
          dividends.isNotEmpty ||
          usedByRule.isNotEmpty) {
        await (_db.update(_db.holdings)..where((h) => h.id.equals(id))).write(
          const HoldingsCompanion(archived: Value(true)),
        );
        return;
      }
      await (_db.delete(_db.holdings)..where((h) => h.id.equals(id))).go();
    });
  }

  Future<void> _requireActiveHolding(int holdingId) async {
    final holding = await getHolding(holdingId);
    if (holding == null || holding.archived) {
      throw const AppException('Choose a holding');
    }
  }

  Future<int> addContribution({
    required int holdingId,
    required int amountPaisa,
    required DateTime contributedOn,
    String? note,
    RecordSource source = RecordSource.manual,
    int? salaryRunId,
  }) {
    return _db.transaction(() async {
      await _requireActiveHolding(holdingId);
      return _db
          .into(_db.investmentContributions)
          .insert(
            InvestmentContributionsCompanion.insert(
              holdingId: holdingId,
              amountPaisa: amountPaisa,
              contributedOn: contributedOn,
              source: source,
              note: Value(_clean(note)),
              salaryRunId: Value(salaryRunId),
            ),
          );
    });
  }

  Future<void> updateContribution(InvestmentContribution item) async {
    await _db.transaction(() async {
      final stored = await getContribution(item.id);
      if (stored == null) {
        throw const AppException('This record no longer exists');
      }
      if (item.holdingId != stored.holdingId) {
        await _requireActiveHolding(item.holdingId);
      }
      await (_db.update(
        _db.investmentContributions,
      )..where((c) => c.id.equals(item.id))).write(
        InvestmentContributionsCompanion(
          holdingId: Value(item.holdingId),
          amountPaisa: Value(item.amountPaisa),
          contributedOn: Value(item.contributedOn),
          note: Value(_clean(item.note)),
        ),
      );
    });
  }

  Future<void> deleteContribution(int id) async {
    await (_db.delete(
      _db.investmentContributions,
    )..where((c) => c.id.equals(id))).go();
  }

  Future<InvestmentContribution?> getContribution(int id) {
    return (_db.select(
      _db.investmentContributions,
    )..where((c) => c.id.equals(id))).getSingleOrNull();
  }

  Future<int> addDividend({
    required int holdingId,
    required int amountPaisa,
    required DateTime receivedOn,
    String? note,
    RecordSource source = RecordSource.manual,
  }) {
    return _db.transaction(() async {
      await _requireActiveHolding(holdingId);
      return _db
          .into(_db.dividends)
          .insert(
            DividendsCompanion.insert(
              holdingId: holdingId,
              amountPaisa: amountPaisa,
              receivedOn: receivedOn,
              source: source,
              note: Value(_clean(note)),
            ),
          );
    });
  }

  Future<void> updateDividend(Dividend item) async {
    await _db.transaction(() async {
      final stored = await getDividend(item.id);
      if (stored == null) {
        throw const AppException('This record no longer exists');
      }
      if (item.holdingId != stored.holdingId) {
        await _requireActiveHolding(item.holdingId);
      }
      await (_db.update(
        _db.dividends,
      )..where((d) => d.id.equals(item.id))).write(
        DividendsCompanion(
          holdingId: Value(item.holdingId),
          amountPaisa: Value(item.amountPaisa),
          receivedOn: Value(item.receivedOn),
          note: Value(_clean(item.note)),
        ),
      );
    });
  }

  Future<void> deleteDividend(int id) async {
    await (_db.delete(_db.dividends)..where((d) => d.id.equals(id))).go();
  }

  Future<Dividend?> getDividend(int id) {
    return (_db.select(
      _db.dividends,
    )..where((d) => d.id.equals(id))).getSingleOrNull();
  }

  Future<int?> getValuation(YearMonth month) async {
    final row =
        await (_db.select(_db.portfolioValuations)..where(
              (v) => v.year.equals(month.year) & v.month.equals(month.month),
            ))
            .getSingleOrNull();
    return row?.valuePaisa;
  }

  Future<void> setValuation(YearMonth month, int? valuePaisa) async {
    if (valuePaisa == null) {
      await (_db.delete(_db.portfolioValuations)..where(
            (v) => v.year.equals(month.year) & v.month.equals(month.month),
          ))
          .go();
      return;
    }
    await _db
        .into(_db.portfolioValuations)
        .insert(
          PortfolioValuationsCompanion.insert(
            year: month.year,
            month: month.month,
            valuePaisa: valuePaisa,
          ),
          onConflict: DoUpdate(
            (old) =>
                PortfolioValuationsCompanion(valuePaisa: Value(valuePaisa)),
            target: [
              _db.portfolioValuations.year,
              _db.portfolioValuations.month,
            ],
          ),
        );
  }

  Future<PortfolioData> getPortfolioData() {
    return _db.transaction(() async {
      final holdings = await _allHoldings();
      final contributions = await _db.select(_db.investmentContributions).get();
      final dividends = await _db.select(_db.dividends).get();
      final valuations = await _db.select(_db.portfolioValuations).get();
      return PortfolioData(
        holdings: holdings,
        contributions: contributions,
        dividends: dividends,
        valuations: valuations,
      );
    });
  }

  /// Emits a fresh snapshot now and after every change to the investment
  /// tables. The update listener is attached before the first read so no
  /// change can slip between the two.
  Stream<PortfolioData> watchPortfolioData() {
    late final StreamController<PortfolioData> controller;
    StreamSubscription<Set<TableUpdate>>? updates;
    var running = false;
    var again = false;

    Future<void> refresh() async {
      if (running) {
        again = true;
        return;
      }
      running = true;
      do {
        again = false;
        try {
          final data = await getPortfolioData();
          if (!controller.isClosed) {
            controller.add(data);
          }
        } catch (e, st) {
          if (!controller.isClosed) {
            controller.addError(e, st);
          }
        }
      } while (again && !controller.isClosed);
      running = false;
    }

    controller = StreamController<PortfolioData>(
      onListen: () {
        updates = _db
            .tableUpdates(
              TableUpdateQuery.onAllTables([
                _db.holdings,
                _db.investmentContributions,
                _db.dividends,
                _db.portfolioValuations,
              ]),
            )
            .listen((_) => unawaited(refresh()));
        unawaited(refresh());
      },
      onCancel: () async {
        await updates?.cancel();
        await controller.close();
      },
    );
    return controller.stream;
  }

  String? _clean(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
