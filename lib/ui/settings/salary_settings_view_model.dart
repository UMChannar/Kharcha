import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/domain/salary_schedule.dart';

class SalarySettingsViewModel extends ChangeNotifier {
  SalarySettingsViewModel({required this._settings, required this._clock}) {
    unawaited(_load());
  }

  final SettingsRepository _settings;
  final Clock _clock;

  int _salaryDay = 1;
  int? _defaultSalaryPaisa;
  late YearMonth _trackingStart = SalarySchedule.suggestedTrackingStart(
    _clock.today(),
    1,
  );
  bool _trackingStartTouched = false;
  bool _salaryInputInvalid = false;
  bool _isLoaded = false;
  bool _isSaving = false;
  String? _errorMessage;
  bool _disposed = false;

  int get salaryDay => _salaryDay;
  int? get defaultSalaryPaisa => _defaultSalaryPaisa;
  YearMonth get trackingStart => _trackingStart;
  YearMonth get latestTrackingStart => YearMonth.fromDate(
    DateTime(_clock.today().year, _clock.today().month + 12),
  );
  bool get isLoaded => _isLoaded;
  bool get isSaving => _isSaving;
  String? get errorMessage => _errorMessage;
  YearMonth get earliestTrackingStart =>
      SettingsRepository.earliestTrackingStart(_clock.today());
  bool get canSave => _isLoaded && !_isSaving && !_salaryInputInvalid;

  Future<void> _load() async {
    try {
      final saved = await _settings.get();
      _salaryDay = saved.salaryDay;
      _defaultSalaryPaisa = saved.defaultSalaryPaisa;
      final start = saved.trackingStart;
      if (start != null) {
        _trackingStart = start.compareTo(earliestTrackingStart) < 0
            ? earliestTrackingStart
            : start;
        _trackingStartTouched = true;
      } else {
        _trackingStart = SalarySchedule.suggestedTrackingStart(
          _clock.today(),
          _salaryDay,
        );
      }
    } catch (e) {
      _errorMessage = userMessage(e);
    }
    _isLoaded = true;
    _notify();
  }

  void setSalaryDay(int day) {
    _salaryDay = day;
    if (!_trackingStartTouched) {
      _trackingStart = SalarySchedule.suggestedTrackingStart(
        _clock.today(),
        day,
      );
    }
    _notify();
  }

  void setDefaultSalary(int? paisa, {bool isInvalid = false}) {
    _defaultSalaryPaisa = paisa;
    _salaryInputInvalid = isInvalid;
    _notify();
  }

  void setTrackingStart(YearMonth month) {
    _trackingStart = month;
    _trackingStartTouched = true;
    _notify();
  }

  Future<bool> save() async {
    if (!canSave) {
      return false;
    }
    _isSaving = true;
    _errorMessage = null;
    _notify();
    try {
      await _settings.save(
        SalarySettings(
          salaryDay: _salaryDay,
          defaultSalaryPaisa: _defaultSalaryPaisa,
          trackingStart: _trackingStart,
        ),
      );
      return true;
    } catch (e) {
      _errorMessage = userMessage(e);
      return false;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
