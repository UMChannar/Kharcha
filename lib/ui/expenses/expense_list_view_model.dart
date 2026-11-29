import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/domain/models/day_total.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/domain/spending_summary.dart';

class ExpenseListViewModel extends ChangeNotifier {
  ExpenseListViewModel({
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
  List<(DayTotal, List<ExpenseWithCategory>)> _groups = const [];
  int _monthTotalPaisa = 0;
  bool _isLoading = true;
  String? _errorMessage;

  YearMonth get selectedMonth => _selectedMonth;
  YearMonth get currentMonth => YearMonth.fromDate(_clock.today());
  DateTime get today => _clock.today();
  List<(DayTotal, List<ExpenseWithCategory>)> get groups => _groups;
  int get monthTotalPaisa => _monthTotalPaisa;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setMonth(YearMonth month) {
    _selectedMonth = month;
    _isLoading = true;
    notifyListeners();
    _subscribe();
  }

  Future<void> delete(int id) async {
    try {
      await _expenses.delete(id);
    } catch (e) {
      _errorMessage = userMessage(e);
      notifyListeners();
    }
  }

  void _subscribe() {
    unawaited(_sub?.cancel());
    _sub = _expenses
        .watchInRange(_selectedMonth.start, _selectedMonth.endExclusive)
        .listen(
          _onData,
          onError: (Object e) {
            _errorMessage = userMessage(e);
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  void _onData(List<ExpenseWithCategory> items) {
    final days = SpendingSummary.byDay(items);
    _groups = [
      for (final day in days)
        (
          day,
          items.where((i) {
            final d = i.expense.spentOn;
            return d.year == day.day.year &&
                d.month == day.day.month &&
                d.day == day.day.day;
          }).toList(),
        ),
    ];
    _monthTotalPaisa = SpendingSummary.total(items);
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    super.dispose();
  }
}
