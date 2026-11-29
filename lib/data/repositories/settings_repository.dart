import 'package:drift/drift.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/salary_settings.dart';

class SettingsRepository {
  SettingsRepository(this._db, {required this._clock});

  final AppDatabase _db;
  final Clock _clock;

  /// How far back salary tracking may start, in months.
  static const int maxTrackingMonthsBack = 12;

  /// The earliest month tracking may start from, for the given [today].
  static YearMonth earliestTrackingStart(DateTime today) => YearMonth.fromDate(
    DateTime(today.year, today.month - maxTrackingMonthsBack),
  );

  static const SalarySettings _defaults = SalarySettings(salaryDay: 1);

  SalarySettings _map(AppSettingsRow? row) {
    if (row == null) {
      return _defaults;
    }
    final year = row.trackingStartYear;
    final month = row.trackingStartMonth;
    return SalarySettings(
      salaryDay: row.salaryDay,
      defaultSalaryPaisa: row.defaultSalaryPaisa,
      trackingStart: year == null || month == null
          ? null
          : YearMonth(year, month),
    );
  }

  Future<SalarySettings> get() async {
    await _db.customStatement(
      'INSERT OR IGNORE INTO app_settings (id, salary_day) VALUES (1, 1)',
    );
    final row = await (_db.select(
      _db.appSettings,
    )..where((s) => s.id.equals(1))).getSingleOrNull();
    return _map(row);
  }

  Stream<SalarySettings> watch() {
    return (_db.select(
      _db.appSettings,
    )..where((s) => s.id.equals(1))).watchSingleOrNull().map(_map);
  }

  Future<void> save(SalarySettings settings) async {
    if (settings.salaryDay < 1 || settings.salaryDay > 28) {
      throw const AppException('Salary day must be between 1 and 28');
    }
    final usual = settings.defaultSalaryPaisa;
    if (usual != null && usual <= 0) {
      throw const AppException('Enter a valid amount');
    }
    final start = settings.trackingStart;
    if (start != null &&
        start.compareTo(earliestTrackingStart(_clock.today())) < 0) {
      throw const AppException('Tracking can start at most 12 months back');
    }
    await _db
        .into(_db.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion(
            id: const Value(1),
            salaryDay: Value(settings.salaryDay),
            defaultSalaryPaisa: Value(usual),
            trackingStartYear: Value(start?.year),
            trackingStartMonth: Value(start?.month),
          ),
        );
  }
}
