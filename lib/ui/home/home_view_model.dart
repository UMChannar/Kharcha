import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/domain/models/category_total.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';
import 'package:kharcha/domain/models/salary_run_summary.dart';
import 'package:kharcha/domain/models/salary_settings.dart';
import 'package:kharcha/domain/models/savings_account_balance.dart';
import 'package:kharcha/domain/portfolio_calculator.dart';
import 'package:kharcha/domain/salary_schedule.dart';
import 'package:kharcha/domain/spending_summary.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required ExpenseRepository expenses,
    required SavingsRepository savings,
    required InvestmentRepository investments,
    required SalaryRepository salary,
    required SettingsRepository settings,
    required Clock clock,
  }) : _expenses = expenses,
       _clock = clock {
    _subscribeMonth(YearMonth.fromDate(clock.today()));
    _recentSub = expenses.watchRecent(5).listen(_onRecent, onError: _onError);
    _savingsSub = savings.watchActiveWithBalances().listen(
      _onSavings,
      onError: _onSideError,
    );
    _portfolioSub = investments.watchPortfolioData().listen(
      _onPortfolio,
      onError: _onSideError,
    );
    _runsSub = salary.watchRunSummaries().listen(
      _onRuns,
      onError: _onSideError,
    );
    _settingsSub = settings.watch().listen(_onSettings, onError: _onSideError);
  }

  final ExpenseRepository _expenses;
  final Clock _clock;
  late YearMonth _month;
  StreamSubscription<List<ExpenseWithCategory>>? _monthSub;
  late final StreamSubscription<List<ExpenseWithCategory>> _recentSub;
  late final StreamSubscription<List<SavingsAccountBalance>> _savingsSub;
  late final StreamSubscription<PortfolioData> _portfolioSub;
  late final StreamSubscription<List<SalaryRunSummary>> _runsSub;
  late final StreamSubscription<SalarySettings> _settingsSub;
  StreamSubscription<List<ExpenseWithCategory>>? _discretionarySub;
  bool _disposed = false;

  void _subscribeMonth(YearMonth month) {
    _month = month;
    unawaited(_monthSub?.cancel());
    _monthSub = _expenses
        .watchInRange(month.start, month.endExclusive)
        .listen(_onMonth, onError: _onError);
    unawaited(_discretionarySub?.cancel());
    _discretionarySpentPaisa = 0;
    _discretionarySub = _expenses
        .watchDiscretionaryInRange(month.start, month.endExclusive)
        .listen(_onDiscretionary, onError: _onSideError);
  }

  void refreshIfMonthChanged() {
    final current = YearMonth.fromDate(_clock.today());
    if (current != _month) {
      _monthLoaded = false;
      _subscribeMonth(current);
      _notify();
    } else if (pendingMonth != _lastPendingMonth) {
      _notify();
    }
  }

  YearMonth? _lastPendingMonth;
  int _monthTotalPaisa = 0;
  List<CategoryTotal> _topCategories = const [];
  List<ExpenseWithCategory> _recent = const [];
  bool _monthLoaded = false;
  bool _recentLoaded = false;
  int _totalSavedPaisa = 0;
  int _activePotCount = 0;
  PortfolioSummary _portfolio = PortfolioCalculator.summary(
    PortfolioData.empty,
  );
  String? _errorMessage;
  int _discretionarySpentPaisa = 0;
  List<SalaryRunSummary> _runs = const [];
  SalarySettings _settings = const SalarySettings(salaryDay: 1);

  YearMonth get currentMonth => _month;
  int get monthTotalPaisa => _monthTotalPaisa;
  List<CategoryTotal> get topCategories => _topCategories;
  List<ExpenseWithCategory> get recent => _recent;
  int get totalSavedPaisa => _totalSavedPaisa;
  int get activePotCount => _activePotCount;
  PortfolioSummary get portfolio => _portfolio;
  bool get isLoading => !(_monthLoaded && _recentLoaded);
  String? get errorMessage => _errorMessage;

  /// Spent this month on records not created by a salary run.
  int get discretionarySpentPaisa => _discretionarySpentPaisa;

  SalaryRunSummary? get currentRun {
    for (final run in _runs) {
      if (run.month == _month && run.run.status == SalaryRunStatus.confirmed) {
        return run;
      }
    }
    return null;
  }

  int? get spendingMoneyPaisa => currentRun?.spendingMoneyPaisa;

  int? get leftPaisa {
    final spending = spendingMoneyPaisa;
    return spending == null ? null : spending - _discretionarySpentPaisa;
  }

  /// The oldest month whose salary has not been recorded or skipped yet.
  YearMonth? get pendingMonth {
    final months = SalarySchedule.pendingMonths(
      today: _clock.today(),
      salaryDay: _settings.salaryDay,
      trackingStart: _settings.trackingStart,
      processed: {for (final run in _runs) run.month},
    );
    return months.isEmpty ? null : months.first;
  }

  void _onMonth(List<ExpenseWithCategory> items) {
    _monthTotalPaisa = SpendingSummary.total(items);
    _topCategories = SpendingSummary.byCategory(items).take(3).toList();
    _monthLoaded = true;
    _errorMessage = null;
    _notify();
  }

  void _onDiscretionary(List<ExpenseWithCategory> items) {
    _discretionarySpentPaisa = SpendingSummary.total(items);
    _notify();
  }

  void _onRuns(List<SalaryRunSummary> runs) {
    _runs = runs;
    _notify();
  }

  void _onSettings(SalarySettings settings) {
    _settings = settings;
    _notify();
  }

  void _onRecent(List<ExpenseWithCategory> items) {
    _recent = items;
    _recentLoaded = true;
    _errorMessage = null;
    _notify();
  }

  void _onSavings(List<SavingsAccountBalance> pots) {
    _activePotCount = pots.length;
    _totalSavedPaisa = pots.fold(0, (sum, p) => sum + p.balancePaisa);
    _notify();
  }

  void _onPortfolio(PortfolioData data) {
    _portfolio = PortfolioCalculator.summary(data);
    _notify();
  }

  void _onSideError(Object error) {
    _errorMessage = userMessage(error);
    _notify();
  }

  void _onError(Object error) {
    _errorMessage = userMessage(error);
    _monthLoaded = true;
    _recentLoaded = true;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      _lastPendingMonth = pendingMonth;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_monthSub?.cancel());
    unawaited(_discretionarySub?.cancel());
    unawaited(_runsSub.cancel());
    unawaited(_settingsSub.cancel());
    unawaited(_recentSub.cancel());
    unawaited(_savingsSub.cancel());
    unawaited(_portfolioSub.cancel());
    super.dispose();
  }
}
