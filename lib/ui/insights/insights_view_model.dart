import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/domain/models/category_total.dart';
import 'package:kharcha/domain/models/day_total.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/domain/models/month_total.dart';
import 'package:kharcha/domain/spending_summary.dart';

enum InsightsMode { byCategory, byDay, byMonth }

class InsightsViewModel extends ChangeNotifier {
  InsightsViewModel({
    required ExpenseRepository expenseRepo,
    required Clock clock,
  }) : _expenses = expenseRepo,
       _clock = clock,
       _selectedMonth = YearMonth.fromDate(clock.today()) {
    _subscribe();
  }

  final ExpenseRepository _expenses;
  final Clock _clock;
  StreamSubscription<List<ExpenseWithCategory>>? _sub;

  YearMonth _selectedMonth;
  InsightsMode _mode = InsightsMode.byCategory;
  List<CategoryTotal> _categoryTotals = const [];
  List<DayTotal> _dayTotals = const [];
  List<MonthTotal> _monthTotals = const [];
  bool _isLoading = true;
  String? _errorMessage;

  YearMonth get selectedMonth => _selectedMonth;
  YearMonth get currentMonth => YearMonth.fromDate(_clock.today());
  InsightsMode get mode => _mode;
  List<CategoryTotal> get categoryTotals => _categoryTotals;
  List<DayTotal> get dayTotals => _dayTotals;
  List<MonthTotal> get monthTotals => _monthTotals;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setMode(InsightsMode mode) {
    _mode = mode;
    _isLoading = true;
    notifyListeners();
    _subscribe();
  }

  void setMonth(YearMonth month) {
    _selectedMonth = month;
    _isLoading = true;
    notifyListeners();
    _subscribe();
  }

  void _subscribe() {
    unawaited(_sub?.cancel());
    final YearMonth from;
    final YearMonth to;
    if (_mode == InsightsMode.byMonth) {
      to = currentMonth;
      var f = to;
      for (var i = 0; i < 11; i++) {
        f = f.previous();
      }
      from = f;
    } else if (_mode == InsightsMode.byCategory) {
      to = _selectedMonth;
      var f = to;
      for (var i = 0; i < 5; i++) {
        f = f.previous();
      }
      from = f;
    } else {
      from = _selectedMonth;
      to = _selectedMonth;
    }
    _sub = _expenses
        .watchInRange(from.start, to.endExclusive)
        .listen(
          (items) {
            final monthItems = _mode == InsightsMode.byCategory
                ? items
                      .where(
                        (e) =>
                            YearMonth.fromDate(e.expense.spentOn) ==
                            _selectedMonth,
                      )
                      .toList()
                : items;
            _categoryTotals = SpendingSummary.byCategory(monthItems);
            _dayTotals = SpendingSummary.byDay(monthItems);
            _monthTotals = SpendingSummary.byMonth(items, from, to);
            _isLoading = false;
            _errorMessage = null;
            notifyListeners();
          },
          onError: (Object e) {
            _errorMessage = userMessage(e);
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    super.dispose();
  }
}
