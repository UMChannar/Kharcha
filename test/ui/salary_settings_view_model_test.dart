import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/ui/settings/salary_settings_view_model.dart';

class _FakeClock extends Clock {
  _FakeClock(this.current);

  final DateTime current;

  @override
  DateTime now() => current;
}

void main() {
  late AppDatabase db;
  late SettingsRepository settings;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    settings = SettingsRepository(
      db,
      clock: _FakeClock(DateTime(2026, 11, 29)),
    );
  });

  tearDown(() => db.close());

  Future<SalarySettingsViewModel> loaded() async {
    final vm = SalarySettingsViewModel(
      settings: settings,
      clock: _FakeClock(DateTime(2026, 11, 29)),
    );
    addTearDown(vm.dispose);
    while (!vm.isLoaded) {
      await Future<void>.delayed(Duration.zero);
    }
    return vm;
  }

  test(
    'a saved start older than 12 months loads clamped and can be saved',
    () async {
      final older = SettingsRepository(
        db,
        clock: _FakeClock(DateTime(2026, 1, 15)),
      );
      await older.save(
        const SalarySettings(salaryDay: 5, trackingStart: YearMonth(2025, 1)),
      );

      final vm = await loaded();

      expect(vm.earliestTrackingStart, const YearMonth(2025, 11));
      expect(vm.trackingStart, const YearMonth(2025, 11));
      expect(vm.salaryDay, 5);
      expect(await vm.save(), isTrue);
      expect(vm.errorMessage, isNull);
      expect((await settings.get()).trackingStart, const YearMonth(2025, 11));
    },
  );

  test('an invalid usual-salary entry disables saving', () async {
    final vm = await loaded();
    expect(vm.canSave, isTrue);

    vm.setDefaultSalary(null, isInvalid: true);

    expect(vm.canSave, isFalse);
    expect(await vm.save(), isFalse);
  });

  test('an empty usual salary means no default', () async {
    final vm = await loaded();

    vm.setDefaultSalary(null);

    expect(vm.canSave, isTrue);
    expect(vm.defaultSalaryPaisa, isNull);
    expect(await vm.save(), isTrue);
    expect((await settings.get()).defaultSalaryPaisa, isNull);
  });
}
