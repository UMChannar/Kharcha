import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/salary_run_summary.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/domain/salary_schedule.dart';

class SalaryHistoryViewModel extends ChangeNotifier {
  SalaryHistoryViewModel({
    required SalaryRepository salary,
    required SettingsRepository settings,
    required this._clock,
  }) {
    _runsSub = salary.watchRunSummaries().listen((items) {
      _summaries = items;
      _runsLoaded = true;
      _errorMessage = null;
      _notify();
    }, onError: _onError);
    _settingsSub = settings.watch().listen((value) {
      _settings = value;
      _settingsLoaded = true;
      _notify();
    }, onError: _onError);
  }

  final Clock _clock;
  late final StreamSubscription<List<SalaryRunSummary>> _runsSub;
  late final StreamSubscription<SalarySettings> _settingsSub;

  List<SalaryRunSummary> _summaries = const [];
  SalarySettings _settings = const SalarySettings(salaryDay: 1);
  bool _runsLoaded = false;
  bool _settingsLoaded = false;
  String? _errorMessage;
  bool _disposed = false;

  List<SalaryRunSummary> get summaries => _summaries;
  bool get isLoading => !(_runsLoaded && _settingsLoaded);
  String? get errorMessage => _errorMessage;

  List<YearMonth> get pending => SalarySchedule.pendingMonths(
    today: _clock.today(),
    salaryDay: _settings.salaryDay,
    trackingStart: _settings.trackingStart,
    processed: {for (final s in _summaries) s.month},
  );

  void _onError(Object error) {
    _errorMessage = userMessage(error);
    _runsLoaded = true;
    _settingsLoaded = true;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_runsSub.cancel());
    unawaited(_settingsSub.cancel());
    super.dispose();
  }
}
