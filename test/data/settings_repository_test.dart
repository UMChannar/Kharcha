import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/salary_settings.dart';

class _FakeClock extends Clock {
  @override
  DateTime now() => DateTime(2026, 11, 29, 9);
}

void main() {
  late AppDatabase db;
  late SettingsRepository settings;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    settings = SettingsRepository(db, clock: _FakeClock());
  });

  tearDown(() => db.close());

  test('fresh database has defaults', () async {
    final value = await settings.get();
    expect(value.salaryDay, 1);
    expect(value.defaultSalaryPaisa, isNull);
    expect(value.trackingStart, isNull);
    expect(value.isSetUp, isFalse);
  });

  test('save round-trips', () async {
    await settings.save(
      const SalarySettings(
        salaryDay: 25,
        defaultSalaryPaisa: 15000000,
        trackingStart: YearMonth(2026, 12),
      ),
    );
    final value = await settings.get();
    expect(value.salaryDay, 25);
    expect(value.defaultSalaryPaisa, 15000000);
    expect(value.trackingStart, const YearMonth(2026, 12));
    expect(value.isSetUp, isTrue);
    expect(await db.select(db.appSettings).get(), hasLength(1));
  });

  test('salary day outside 1 to 28 is rejected', () async {
    await expectLater(
      settings.save(const SalarySettings(salaryDay: 29)),
      throwsA(isA<AppException>()),
    );
    await expectLater(
      settings.save(const SalarySettings(salaryDay: 0)),
      throwsA(isA<AppException>()),
    );
  });

  test('zero usual salary is rejected', () async {
    await expectLater(
      settings.save(const SalarySettings(salaryDay: 1, defaultSalaryPaisa: 0)),
      throwsA(isA<AppException>()),
    );
  });

  test('tracking start up to 12 months back is accepted', () async {
    await settings.save(
      const SalarySettings(salaryDay: 1, trackingStart: YearMonth(2025, 11)),
    );
    final value = await settings.get();
    expect(value.trackingStart, const YearMonth(2025, 11));
  });

  test('tracking start more than 12 months back is rejected', () async {
    await expectLater(
      settings.save(
        const SalarySettings(salaryDay: 1, trackingStart: YearMonth(2025, 10)),
      ),
      throwsA(isA<AppException>()),
    );
  });
}
