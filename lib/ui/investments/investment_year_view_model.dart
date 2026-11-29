import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/portfolio_year_view.dart';
import 'package:kharcha/domain/portfolio_calculator.dart';

class InvestmentYearViewModel extends ChangeNotifier {
  InvestmentYearViewModel({
    required InvestmentRepository investments,
    required this._clock,
    required int initialYear,
  }) : _year = initialYear {
    _recompute();
    _sub = investments.watchPortfolioData().listen(
      (data) {
        _data = data;
        _isLoading = false;
        _errorMessage = null;
        _recompute();
        _notify();
      },
      onError: (Object e) {
        _errorMessage = userMessage(e);
        _isLoading = false;
        _notify();
      },
    );
  }

  final Clock _clock;
  late final StreamSubscription<PortfolioData> _sub;

  PortfolioData _data = PortfolioData.empty;
  int _year;
  int _minYear = 0;
  late PortfolioYearView _view;
  bool _isLoading = true;
  String? _errorMessage;
  bool _disposed = false;

  int get year => _year;
  int get minYear => _minYear;
  int get maxYear => _clock.today().year;
  PortfolioYearView get view => _view;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void setYear(int value) {
    _year = value < _minYear ? _minYear : (value > maxYear ? maxYear : value);
    _recompute();
    _notify();
  }

  void _recompute() {
    final years = PortfolioCalculator.availableYears(_data, _clock.today());
    _minYear = years.first < _year ? years.first : _year;
    _view = PortfolioCalculator.yearView(_year, _data);
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_sub.cancel());
    super.dispose();
  }
}
