import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/allocation_calculator.dart';
import 'package:kharcha/domain/models/salary_draft.dart';
import 'package:kharcha/domain/salary_already_processed_exception.dart';
import 'package:kharcha/domain/salary_schedule.dart';
import 'package:kharcha/ui/salary/salary_prompt_result.dart';

class SalaryConfirmViewModel extends ChangeNotifier {
  SalaryConfirmViewModel({
    required this._salary,
    required this._settings,
    required this._rules,
    required this._clock,
    required this.month,
  }) {
    unawaited(_load());
  }

  final SalaryRepository _salary;
  final SettingsRepository _settings;
  final AllocationRuleRepository _rules;
  final Clock _clock;
  final YearMonth month;

  SalaryDraft? _draft;
  bool _isLate = false;
  bool _isLoaded = false;
  bool _isBusy = false;
  String? _errorMessage;
  bool _disposed = false;

  SalaryDraft? get draft => _draft;
  bool get isLate => _isLate;
  bool get isLoaded => _isLoaded;
  bool get isBusy => _isBusy;
  String? get errorMessage => _errorMessage;

  List<String> get validationMessages {
    final current = _draft;
    return current == null ? const [] : AllocationCalculator.validate(current);
  }

  bool get canConfirm =>
      _isLoaded && !_isBusy && _draft != null && validationMessages.isEmpty;

  Future<void> _load() async {
    try {
      final settings = await _settings.get();
      final rules = await _rules.getActive();
      final targets = await _rules.getActiveTargets();
      final last = await _salary.lastConfirmedSalaryPaisa();
      final date = SalarySchedule.salaryDate(month, settings.salaryDay);
      _isLate = _clock.today().isAfter(date);
      _draft = AllocationCalculator.buildDraft(
        month: month,
        salaryDate: date,
        salaryPaisa: last ?? settings.defaultSalaryPaisa,
        rules: rules,
        targets: targets,
      );
    } catch (e) {
      _errorMessage = userMessage(e);
    }
    _isLoaded = true;
    _notify();
  }

  void setSalary(int? paisa) {
    final current = _draft;
    if (current == null) {
      return;
    }
    _draft = AllocationCalculator.withSalary(current, paisa);
    _notify();
  }

  void setLineAmount(int index, int? paisa) {
    final current = _draft;
    if (current == null) {
      return;
    }
    _draft = AllocationCalculator.withLineAmount(current, index, paisa ?? 0);
    _notify();
  }

  void setLineIncluded(int index, bool included) {
    final current = _draft;
    if (current == null) {
      return;
    }
    _draft = AllocationCalculator.withLineIncluded(current, index, included);
    _notify();
  }

  Future<SalaryPromptResult?> confirm() {
    final current = _draft;
    if (current == null || !canConfirm) {
      return Future.value();
    }
    return _run(SalaryPromptResult.confirmed, () => _salary.confirm(current));
  }

  Future<SalaryPromptResult?> skip() {
    if (!_isLoaded || _isBusy) {
      return Future.value();
    }
    return _run(SalaryPromptResult.skipped, () => _salary.skip(month));
  }

  Future<SalaryPromptResult?> _run(
    SalaryPromptResult success,
    Future<void> Function() action,
  ) async {
    _isBusy = true;
    _errorMessage = null;
    _notify();
    try {
      await action();
      return success;
    } on SalaryAlreadyProcessedException catch (e) {
      _errorMessage = e.message;
      return success;
    } catch (e) {
      _errorMessage = userMessage(e);
      return null;
    } finally {
      _isBusy = false;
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
