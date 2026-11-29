import 'package:drift/drift.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/allocation_targets.dart';

class AllocationRuleRepository {
  AllocationRuleRepository(this._db);

  final AppDatabase _db;

  static const String _targetsSql =
      "SELECT 'category' AS type, id, name FROM expense_categories "
      "WHERE archived = 0 "
      "UNION ALL SELECT 'pot', id, name FROM savings_accounts "
      "WHERE archived = 0 "
      "UNION ALL SELECT 'holding', id, name FROM holdings WHERE archived = 0";

  Set<TableInfo<Table, dynamic>> get _targetTables => {
    _db.expenseCategories,
    _db.savingsAccounts,
    _db.holdings,
  };

  AllocationTargets _mapTargets(List<QueryRow> rows) {
    final categories = <int, String>{};
    final pots = <int, String>{};
    final holdings = <int, String>{};
    for (final row in rows) {
      final target = switch (row.read<String>('type')) {
        'category' => categories,
        'pot' => pots,
        _ => holdings,
      };
      target[row.read<int>('id')] = row.read<String>('name');
    }
    return AllocationTargets(
      categories: categories,
      pots: pots,
      holdings: holdings,
    );
  }

  Future<AllocationTargets> getActiveTargets() async {
    final rows = await _db
        .customSelect(_targetsSql, readsFrom: _targetTables)
        .get();
    return _mapTargets(rows);
  }

  Stream<AllocationTargets> watchActiveTargets() {
    return _db
        .customSelect(_targetsSql, readsFrom: _targetTables)
        .watch()
        .map(_mapTargets);
  }

  Stream<List<AllocationRule>> watchAll() {
    return (_db.select(
      _db.allocationRules,
    )..orderBy(_order)).watch().map(_sortByKind);
  }

  Future<List<AllocationRule>> getActive() async {
    final rows =
        await (_db.select(_db.allocationRules)
              ..where((r) => r.active.equals(true))
              ..orderBy(_order))
            .get();
    return _sortByKind(rows);
  }

  Future<AllocationRule?> getById(int id) {
    return (_db.select(
      _db.allocationRules,
    )..where((r) => r.id.equals(id))).getSingleOrNull();
  }

  List<OrderClauseGenerator<$AllocationRulesTable>> get _order => [
    (r) => OrderingTerm.asc(r.sortOrder),
    (r) => OrderingTerm.asc(r.id),
  ];

  List<AllocationRule> _sortByKind(List<AllocationRule> rules) {
    final sorted = [...rules]
      ..sort((a, b) {
        final byKind = a.kind.index.compareTo(b.kind.index);
        if (byKind != 0) {
          return byKind;
        }
        final byOrder = a.sortOrder.compareTo(b.sortOrder);
        return byOrder != 0 ? byOrder : a.id.compareTo(b.id);
      });
    return sorted;
  }

  Future<int> add(AllocationRuleInput input) async {
    final name = NameRules.validate(input.name, maxLength: 40);
    _validateAmount(input);
    return _db.transaction(() async {
      await _requireActiveTarget(input.kind, input.targetId);
      final maxOrder = _db.allocationRules.sortOrder.max();
      final row = await (_db.selectOnly(
        _db.allocationRules,
      )..addColumns([maxOrder])).getSingle();
      return _db
          .into(_db.allocationRules)
          .insert(
            _companion(
              input,
              name,
            ).copyWith(sortOrder: Value((row.read(maxOrder) ?? -1) + 1)),
          );
    });
  }

  Future<void> update(int id, AllocationRuleInput input) async {
    final name = NameRules.validate(input.name, maxLength: 40);
    _validateAmount(input);
    await _db.transaction(() async {
      await _requireActiveTarget(input.kind, input.targetId);
      await (_db.update(
        _db.allocationRules,
      )..where((r) => r.id.equals(id))).write(_companion(input, name));
    });
  }

  Future<void> delete(int id) async {
    await (_db.delete(_db.allocationRules)..where((r) => r.id.equals(id))).go();
  }

  Future<void> setActive(int id, bool active) async {
    await (_db.update(_db.allocationRules)..where((r) => r.id.equals(id)))
        .write(AllocationRulesCompanion(active: Value(active)));
  }

  void _validateAmount(AllocationRuleInput input) {
    switch (input.amountType) {
      case AllocationAmountType.fixed:
        final fixed = input.fixedAmountPaisa;
        if (fixed == null || fixed <= 0 || input.percentBasisPoints != null) {
          throw const AppException('Enter a valid amount');
        }
      case AllocationAmountType.percentOfSalary:
        final basisPoints = input.percentBasisPoints;
        if (basisPoints == null ||
            basisPoints < 1 ||
            basisPoints > 10000 ||
            input.fixedAmountPaisa != null) {
          throw const AppException('Enter a percent from 0.01 to 100');
        }
    }
  }

  AllocationRulesCompanion _companion(AllocationRuleInput input, String name) {
    final id = input.targetId;
    return AllocationRulesCompanion(
      name: Value(name),
      kind: Value(input.kind),
      amountType: Value(input.amountType),
      fixedAmountPaisa: Value(input.fixedAmountPaisa),
      percentBasisPoints: Value(input.percentBasisPoints),
      targetCategoryId: Value(input.kind == AllocationKind.bill ? id : null),
      targetSavingsAccountId: Value(
        input.kind == AllocationKind.savings ? id : null,
      ),
      targetHoldingId: Value(
        input.kind == AllocationKind.investment ? id : null,
      ),
    );
  }

  Future<void> _requireActiveTarget(AllocationKind kind, int id) async {
    final targets = await getActiveTargets();
    if (targets.labelFor(kind, id) == null) {
      throw AppException(switch (kind) {
        AllocationKind.bill => 'Choose a category',
        AllocationKind.savings => 'Choose a pot',
        AllocationKind.investment => 'Choose a holding',
      });
    }
  }
}
