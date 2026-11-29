import 'package:kharcha/core/logging/debug_log.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';

/// Decides which month the salary-day prompt should ask about next.
/// "Remind me later" only lasts for this session (until the next cold launch).
class SalaryPromptViewModel {
  SalaryPromptViewModel({required this._salary, required this._clock});

  final SalaryRepository _salary;
  final Clock _clock;

  bool _snoozedThisSession = false;
  bool isShowing = false;

  /// The oldest month still waiting, or null when nothing should be shown now.
  Future<YearMonth?> nextMonthToPrompt() async {
    if (_snoozedThisSession || isShowing) {
      return null;
    }
    try {
      final pending = await _salary.pendingMonths(_clock.today());
      return pending.isEmpty ? null : pending.first;
    } catch (_) {
      debugLog('Salary prompt check failed');
      return null;
    }
  }

  void snoozeForSession() => _snoozedThisSession = true;
}
