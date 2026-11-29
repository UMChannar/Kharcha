import 'package:drift/drift.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/data/db/app_database.dart';

class CategoryRepository {
  CategoryRepository(this._db);

  final AppDatabase _db;

  Stream<List<ExpenseCategory>> watchActive() {
    return (_db.select(_db.expenseCategories)
          ..where((c) => c.archived.equals(false))
          ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
        .watch();
  }

  Future<List<ExpenseCategory>> getActive() {
    return (_db.select(_db.expenseCategories)
          ..where((c) => c.archived.equals(false))
          ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
        .get();
  }

  Future<List<ExpenseCategory>> getAll() {
    return (_db.select(
      _db.expenseCategories,
    )..orderBy([(c) => OrderingTerm.asc(c.sortOrder)])).get();
  }

  Future<void> add(String name, String iconKey, int paletteIndex) async {
    final trimmed = _validName(name);
    final same = await _withName(trimmed);
    if (same.any((c) => !c.archived)) {
      throw const AppException('A category with this name already exists');
    }
    if (same.isNotEmpty) {
      await (_db.update(
        _db.expenseCategories,
      )..where((c) => c.id.equals(same.first.id))).write(
        ExpenseCategoriesCompanion(
          name: Value(trimmed),
          iconKey: Value(iconKey),
          paletteIndex: Value(paletteIndex),
          archived: const Value(false),
        ),
      );
      return;
    }
    final maxOrder = _db.expenseCategories.sortOrder.max();
    final row = await (_db.selectOnly(
      _db.expenseCategories,
    )..addColumns([maxOrder])).getSingle();
    await _db
        .into(_db.expenseCategories)
        .insert(
          ExpenseCategoriesCompanion.insert(
            name: trimmed,
            iconKey: iconKey,
            paletteIndex: paletteIndex,
            sortOrder: (row.read(maxOrder) ?? -1) + 1,
          ),
        );
  }

  Future<ExpenseCategory?> getById(int id) {
    return (_db.select(
      _db.expenseCategories,
    )..where((c) => c.id.equals(id))).getSingleOrNull();
  }

  Future<void> update(
    int id, {
    required String name,
    required String iconKey,
    required int paletteIndex,
  }) async {
    final trimmed = _validName(name);
    await _ensureNameFree(trimmed, exceptId: id);
    await (_db.update(
      _db.expenseCategories,
    )..where((c) => c.id.equals(id))).write(
      ExpenseCategoriesCompanion(
        name: Value(trimmed),
        iconKey: Value(iconKey),
        paletteIndex: Value(paletteIndex),
      ),
    );
  }

  Future<void> archive(int id) async {
    await _db.transaction(() async {
      final active = await (_db.select(
        _db.expenseCategories,
      )..where((c) => c.archived.equals(false))).get();
      final isActive = active.any((c) => c.id == id);
      if (isActive && active.length <= 1) {
        throw const AppException('Keep at least one category');
      }
      await (_db.update(_db.expenseCategories)..where((c) => c.id.equals(id)))
          .write(const ExpenseCategoriesCompanion(archived: Value(true)));
    });
  }

  Future<void> deleteOrArchive(int id) async {
    final used =
        await (_db.select(_db.expenses)
              ..where((e) => e.categoryId.equals(id))
              ..limit(1))
            .get();
    final usedByRule =
        await (_db.select(_db.allocationRules)
              ..where((r) => r.targetCategoryId.equals(id))
              ..limit(1))
            .get();
    if (used.isNotEmpty || usedByRule.isNotEmpty) {
      await archive(id);
      return;
    }
    await _db.transaction(() async {
      final active = await (_db.select(
        _db.expenseCategories,
      )..where((c) => c.archived.equals(false))).get();
      if (active.length <= 1 && active.any((c) => c.id == id)) {
        throw const AppException('Keep at least one category');
      }
      await (_db.delete(
        _db.expenseCategories,
      )..where((c) => c.id.equals(id))).go();
    });
  }

  String _validName(String name) => NameRules.validate(name, maxLength: 40);

  Future<List<ExpenseCategory>> _withName(String name) async {
    return (await getAll()).where((c) => NameRules.same(c.name, name)).toList();
  }

  Future<void> _ensureNameFree(String name, {required int exceptId}) async {
    final clashes = (await _withName(name)).where((c) => c.id != exceptId);
    if (clashes.any((c) => c.archived)) {
      throw const AppException('An archived category already uses this name');
    }
    if (clashes.isNotEmpty) {
      throw const AppException('A category with this name already exists');
    }
  }
}
