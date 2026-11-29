import 'package:drift/drift.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/savings_account_balance.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';

class SavingsRepository {
  SavingsRepository(this._db);

  final AppDatabase _db;

  static const String _balanceSql =
      "COALESCE(SUM(CASE e.kind WHEN 'deposit' THEN e.amount_paisa "
      'ELSE -e.amount_paisa END), 0)';

  static const String _selectWithBalance =
      'SELECT a.*, $_balanceSql AS balance FROM savings_accounts a '
      'LEFT JOIN savings_entries e ON e.account_id = a.id';

  static const String _activeSql =
      '$_selectWithBalance WHERE a.archived = 0 GROUP BY a.id '
      'ORDER BY a.sort_order, a.id';

  static const String _oneSql =
      '$_selectWithBalance WHERE a.id = ? GROUP BY a.id';

  Set<TableInfo<Table, dynamic>> get _tables => {
    _db.savingsAccounts,
    _db.savingsEntries,
  };

  SavingsAccountBalance _map(QueryRow row) => SavingsAccountBalance(
    account: _db.savingsAccounts.map(row.data),
    balancePaisa: row.read<int>('balance'),
  );

  Stream<List<SavingsAccountBalance>> watchActiveWithBalances() {
    return _db
        .customSelect(_activeSql, readsFrom: _tables)
        .watch()
        .map((rows) => rows.map(_map).toList());
  }

  Future<List<SavingsAccountBalance>> getActiveWithBalances() async {
    final rows = await _db.customSelect(_activeSql, readsFrom: _tables).get();
    return rows.map(_map).toList();
  }

  Stream<SavingsAccountBalance?> watchAccount(int id) {
    return _db
        .customSelect(
          _oneSql,
          variables: [Variable.withInt(id)],
          readsFrom: _tables,
        )
        .watch()
        .map((rows) => rows.isEmpty ? null : _map(rows.first));
  }

  Future<int> getBalance(int accountId) async {
    final row = await _db
        .customSelect(
          'SELECT $_balanceSql AS balance FROM savings_entries e '
          'WHERE e.account_id = ?',
          variables: [Variable.withInt(accountId)],
          readsFrom: {_db.savingsEntries},
        )
        .getSingle();
    return row.read<int>('balance');
  }

  Stream<List<SavingsEntry>> watchEntries(int accountId) {
    return (_db.select(_db.savingsEntries)
          ..where((e) => e.accountId.equals(accountId))
          ..orderBy([
            (e) => OrderingTerm.desc(e.entryDate),
            (e) => OrderingTerm.desc(e.id),
          ]))
        .watch();
  }

  Future<SavingsEntry?> getEntry(int id) {
    return (_db.select(
      _db.savingsEntries,
    )..where((e) => e.id.equals(id))).getSingleOrNull();
  }

  Future<List<SavingsAccount>> _allAccounts() {
    return (_db.select(
      _db.savingsAccounts,
    )..orderBy([(a) => OrderingTerm.asc(a.id)])).get();
  }

  Future<void> createAccount(String name) async {
    final trimmed = NameRules.validate(name, maxLength: 40);
    await _db.transaction(() async {
      final all = await _allAccounts();
      final same = all.where((a) => NameRules.same(a.name, trimmed)).toList();
      if (same.any((a) => !a.archived)) {
        throw const AppException('A pot with this name already exists');
      }
      if (same.isNotEmpty) {
        await (_db.update(
          _db.savingsAccounts,
        )..where((a) => a.id.equals(same.first.id))).write(
          SavingsAccountsCompanion(
            name: Value(trimmed),
            archived: const Value(false),
          ),
        );
        return;
      }
      final maxOrder = all.isEmpty
          ? -1
          : all.map((a) => a.sortOrder).reduce((a, b) => a > b ? a : b);
      await _db
          .into(_db.savingsAccounts)
          .insert(
            SavingsAccountsCompanion.insert(
              name: trimmed,
              sortOrder: Value(maxOrder + 1),
            ),
          );
    });
  }

  Future<void> renameAccount(int id, String name) async {
    final trimmed = NameRules.validate(name, maxLength: 40);
    await _db.transaction(() async {
      final clashes = (await _allAccounts()).where(
        (a) => a.id != id && NameRules.same(a.name, trimmed),
      );
      if (clashes.any((a) => a.archived)) {
        throw const AppException('An archived pot already uses this name');
      }
      if (clashes.isNotEmpty) {
        throw const AppException('A pot with this name already exists');
      }
      await (_db.update(_db.savingsAccounts)..where((a) => a.id.equals(id)))
          .write(SavingsAccountsCompanion(name: Value(trimmed)));
    });
  }

  Future<void> removeAccount(int id) async {
    await _db.transaction(() async {
      final account = await (_db.select(
        _db.savingsAccounts,
      )..where((a) => a.id.equals(id))).getSingleOrNull();
      if (account == null) {
        return;
      }
      if (account.isDefault) {
        throw const AppException("The main Savings pot can't be removed");
      }
      final entries =
          await (_db.select(_db.savingsEntries)
                ..where((e) => e.accountId.equals(id))
                ..limit(1))
              .get();
      final usedByRule =
          await (_db.select(_db.allocationRules)
                ..where((r) => r.targetSavingsAccountId.equals(id))
                ..limit(1))
              .get();
      if (entries.isEmpty && usedByRule.isEmpty) {
        await (_db.delete(
          _db.savingsAccounts,
        )..where((a) => a.id.equals(id))).go();
        return;
      }
      if (await getBalance(id) == 0) {
        await (_db.update(_db.savingsAccounts)..where((a) => a.id.equals(id)))
            .write(const SavingsAccountsCompanion(archived: Value(true)));
        return;
      }
      throw const AppException('Withdraw the balance before removing this pot');
    });
  }

  Future<int> addEntry({
    required int accountId,
    required SavingsEntryKind kind,
    required int amountPaisa,
    required DateTime entryDate,
    String? note,
    int? salaryRunId,
  }) {
    return _db.transaction(() async {
      final account = await (_db.select(
        _db.savingsAccounts,
      )..where((a) => a.id.equals(accountId))).getSingleOrNull();
      if (account == null || account.archived) {
        throw const AppException('Choose a pot');
      }
      final id = await _db
          .into(_db.savingsEntries)
          .insert(
            SavingsEntriesCompanion.insert(
              accountId: accountId,
              kind: kind,
              amountPaisa: amountPaisa,
              entryDate: entryDate,
              note: Value(_cleanNote(note)),
              salaryRunId: Value(salaryRunId),
            ),
          );
      await _ensureNotNegative(accountId, 'Not enough in this pot');
      return id;
    });
  }

  Future<void> updateEntry(SavingsEntry entry) async {
    await _db.transaction(() async {
      final stored = await getEntry(entry.id);
      if (stored == null) {
        throw const AppException('This entry no longer exists');
      }
      if (entry.accountId != stored.accountId) {
        throw const AppException("Entries can't be moved between pots");
      }
      await (_db.update(
        _db.savingsEntries,
      )..where((e) => e.id.equals(entry.id))).write(
        SavingsEntriesCompanion(
          kind: Value(entry.kind),
          amountPaisa: Value(entry.amountPaisa),
          entryDate: Value(entry.entryDate),
          note: Value(_cleanNote(entry.note)),
        ),
      );
      await _ensureNotNegative(stored.accountId, _changeMessage);
    });
  }

  Future<void> deleteEntry(int id) async {
    await _db.transaction(() async {
      final entry = await getEntry(id);
      if (entry == null) {
        return;
      }
      await (_db.delete(
        _db.savingsEntries,
      )..where((e) => e.id.equals(id))).go();
      await _ensureNotNegative(entry.accountId, _changeMessage);
    });
  }

  static const String _changeMessage =
      'This change would make the pot balance negative';

  Future<void> _ensureNotNegative(int accountId, String message) async {
    if (await getBalance(accountId) < 0) {
      throw AppException(message);
    }
  }

  String? _cleanNote(String? note) {
    final trimmed = note?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
