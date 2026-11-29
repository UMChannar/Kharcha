import 'package:drift/drift.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/allocation_calculator.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/record_source.dart';
import 'package:kharcha/domain/models/salary_draft.dart';
import 'package:kharcha/domain/models/salary_draft_line.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';
import 'package:kharcha/domain/models/salary_run_summary.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/domain/salary_already_processed_exception.dart';
import 'package:kharcha/domain/salary_schedule.dart';

class SalaryRepository {
  SalaryRepository(
    this._db, {
    required this._expenses,
    required this._savings,
    required this._investments,
    required this._settings,
  });

  final AppDatabase _db;
  final ExpenseRepository _expenses;
  final SavingsRepository _savings;
  final InvestmentRepository _investments;
  final SettingsRepository _settings;

  static const String _summariesSql =
      'SELECT r.*, '
      '(SELECT COALESCE(SUM(amount_paisa), 0) FROM expenses '
      'WHERE salary_run_id = r.id) + '
      '(SELECT COALESCE(SUM(amount_paisa), 0) FROM savings_entries '
      "WHERE salary_run_id = r.id AND kind = 'deposit') + "
      '(SELECT COALESCE(SUM(amount_paisa), 0) FROM investment_contributions '
      'WHERE salary_run_id = r.id) AS allocated '
      'FROM salary_runs r ORDER BY r.year DESC, r.month DESC';

  Set<TableInfo<Table, dynamic>> get _tables => {
    _db.salaryRuns,
    _db.expenses,
    _db.savingsEntries,
    _db.investmentContributions,
  };

  SalaryRunSummary _map(QueryRow row) => SalaryRunSummary(
    run: _db.salaryRuns.map(row.data),
    allocatedPaisa: row.read<int>('allocated'),
  );

  Stream<List<SalaryRunSummary>> watchRunSummaries() {
    return _db
        .customSelect(_summariesSql, readsFrom: _tables)
        .watch()
        .map((rows) => rows.map(_map).toList());
  }

  Future<List<SalaryRunSummary>> getRunSummaries() async {
    final rows = await _db
        .customSelect(_summariesSql, readsFrom: _tables)
        .get();
    return rows.map(_map).toList();
  }

  Future<List<YearMonth>> pendingMonths(DateTime today) async {
    final settings = await _settings.get();
    final runs = await _db.select(_db.salaryRuns).get();
    return SalarySchedule.pendingMonths(
      today: today,
      salaryDay: settings.salaryDay,
      trackingStart: settings.trackingStart,
      processed: {for (final run in runs) YearMonth(run.year, run.month)},
    );
  }

  Future<int?> lastConfirmedSalaryPaisa() async {
    final row =
        await (_db.select(_db.salaryRuns)
              ..where(
                (r) =>
                    r.status.equals(SalaryRunStatus.confirmed.name) &
                    r.salaryPaisa.isNotNull(),
              )
              ..orderBy([
                (r) => OrderingTerm.desc(r.year),
                (r) => OrderingTerm.desc(r.month),
              ])
              ..limit(1))
            .getSingleOrNull();
    return row?.salaryPaisa;
  }

  /// Records the whole salary day in one atomic step: the run, then every
  /// ticked line through the normal repositories. Their own transactions
  /// nest as savepoints, so any failure rolls everything back.
  Future<int> confirm(SalaryDraft draft) async {
    final problems = AllocationCalculator.validate(draft);
    if (problems.isNotEmpty) {
      throw AppException(problems.first);
    }
    return _db.transaction(() async {
      await _ensureNotProcessed(draft.month);
      final included = draft.lines.where((l) => l.included).toList();
      for (final line in included) {
        await _requireActiveTarget(line);
      }
      final runId = await _insertRun(
        draft.month,
        SalaryRunStatus.confirmed,
        draft.salaryPaisa,
      );
      for (final line in included) {
        await _record(line, draft.salaryDate, runId);
      }
      return runId;
    });
  }

  Future<void> skip(YearMonth month) async {
    await _db.transaction(() async {
      await _ensureNotProcessed(month);
      await _insertRun(month, SalaryRunStatus.skipped, null);
    });
  }

  Future<void> _ensureNotProcessed(YearMonth month) async {
    final existing =
        await (_db.select(_db.salaryRuns)
              ..where((r) => r.year.equals(month.year))
              ..where((r) => r.month.equals(month.month))
              ..limit(1))
            .get();
    if (existing.isNotEmpty) {
      throw const SalaryAlreadyProcessedException();
    }
  }

  Future<int> _insertRun(
    YearMonth month,
    SalaryRunStatus status,
    int? salaryPaisa,
  ) {
    return _db
        .into(_db.salaryRuns)
        .insert(
          SalaryRunsCompanion.insert(
            year: month.year,
            month: month.month,
            status: status,
            salaryPaisa: Value(salaryPaisa),
          ),
        );
  }

  Future<void> _requireActiveTarget(SalaryDraftLine line) async {
    final bool active = switch (line.kind) {
      AllocationKind.bill =>
        (await (_db.select(
                  _db.expenseCategories,
                )..where((c) => c.id.equals(line.targetId))).getSingleOrNull())
                ?.archived ==
            false,
      AllocationKind.savings =>
        (await (_db.select(
                  _db.savingsAccounts,
                )..where((a) => a.id.equals(line.targetId))).getSingleOrNull())
                ?.archived ==
            false,
      AllocationKind.investment =>
        (await (_db.select(
                  _db.holdings,
                )..where((h) => h.id.equals(line.targetId))).getSingleOrNull())
                ?.archived ==
            false,
    };
    if (!active) {
      throw AppException('"${line.name}" points to something that was removed');
    }
  }

  Future<void> _record(SalaryDraftLine line, DateTime date, int runId) async {
    switch (line.kind) {
      case AllocationKind.bill:
        await _expenses.add(
          amountPaisa: line.amountPaisa,
          categoryId: line.targetId,
          note: line.name,
          spentOn: date,
          salaryRunId: runId,
        );
      case AllocationKind.savings:
        await _savings.addEntry(
          accountId: line.targetId,
          kind: SavingsEntryKind.deposit,
          amountPaisa: line.amountPaisa,
          entryDate: date,
          note: line.name,
          salaryRunId: runId,
        );
      case AllocationKind.investment:
        await _investments.addContribution(
          holdingId: line.targetId,
          amountPaisa: line.amountPaisa,
          contributedOn: date,
          note: line.name,
          source: RecordSource.salary,
          salaryRunId: runId,
        );
    }
  }
}
