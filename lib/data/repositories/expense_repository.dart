import 'package:drift/drift.dart';
import 'package:kharcha/core/time/date_only.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';

class ExpenseRepository {
  ExpenseRepository(this._db);

  final AppDatabase _db;

  JoinedSelectStatement<HasResultSet, dynamic> _joined() {
    return _db.select(_db.expenses).join([
      innerJoin(
        _db.expenseCategories,
        _db.expenseCategories.id.equalsExp(_db.expenses.categoryId),
      ),
    ]);
  }

  List<ExpenseWithCategory> _map(List<TypedResult> rows) => [
    for (final row in rows)
      ExpenseWithCategory(
        expense: row.readTable(_db.expenses),
        category: row.readTable(_db.expenseCategories),
      ),
  ];

  Stream<List<ExpenseWithCategory>> watchInRange(
    DateTime start,
    DateTime endExclusive,
  ) => _watchRange(start, endExclusive, discretionaryOnly: false);

  /// Like [watchInRange] but without records created by a salary run.
  Stream<List<ExpenseWithCategory>> watchDiscretionaryInRange(
    DateTime start,
    DateTime endExclusive,
  ) => _watchRange(start, endExclusive, discretionaryOnly: true);

  Stream<List<ExpenseWithCategory>> _watchRange(
    DateTime start,
    DateTime endExclusive, {
    required bool discretionaryOnly,
  }) {
    final inRange =
        _db.expenses.spentOn.isBiggerOrEqualValue(DateOnly.toStorage(start)) &
        _db.expenses.spentOn.isSmallerThanValue(
          DateOnly.toStorage(endExclusive),
        );
    final query = _joined()
      ..where(
        discretionaryOnly
            ? inRange & _db.expenses.salaryRunId.isNull()
            : inRange,
      )
      ..orderBy([
        OrderingTerm.desc(_db.expenses.spentOn),
        OrderingTerm.desc(_db.expenses.id),
      ]);
    return query.watch().map(_map);
  }

  Stream<List<ExpenseWithCategory>> watchRecent(int limit) {
    final query = _joined()
      ..orderBy([
        OrderingTerm.desc(_db.expenses.spentOn),
        OrderingTerm.desc(_db.expenses.id),
      ])
      ..limit(limit);
    return query.watch().map(_map);
  }

  Future<ExpenseWithCategory?> latest() async {
    final rows =
        await (_joined()
              ..orderBy([OrderingTerm.desc(_db.expenses.id)])
              ..limit(1))
            .get();
    final mapped = _map(rows);
    return mapped.isEmpty ? null : mapped.first;
  }

  Future<int> add({
    required int amountPaisa,
    required int categoryId,
    String? note,
    required DateTime spentOn,
    int? salaryRunId,
  }) {
    return _db
        .into(_db.expenses)
        .insert(
          ExpensesCompanion.insert(
            amountPaisa: amountPaisa,
            categoryId: categoryId,
            note: Value(_cleanNote(note)),
            spentOn: spentOn,
            salaryRunId: Value(salaryRunId),
          ),
        );
  }

  Future<void> update(Expense expense) async {
    await (_db.update(
      _db.expenses,
    )..where((e) => e.id.equals(expense.id))).write(
      ExpensesCompanion(
        amountPaisa: Value(expense.amountPaisa),
        categoryId: Value(expense.categoryId),
        note: Value(_cleanNote(expense.note)),
        spentOn: Value(expense.spentOn),
      ),
    );
  }

  Future<void> delete(int id) async {
    await (_db.delete(_db.expenses)..where((e) => e.id.equals(id))).go();
  }

  String? _cleanNote(String? note) {
    final trimmed = note?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
