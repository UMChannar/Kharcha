import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/models/portfolio_summary.dart';
import 'package:kharcha/domain/portfolio_calculator.dart';

class PortfolioSummaryViewModel extends ChangeNotifier {
  PortfolioSummaryViewModel({
    required this._investments,
    required this._clock,
  }) {
    _sub = _investments.watchPortfolioData().listen(
      (data) {
        _data = data;
        _summary = PortfolioCalculator.summary(data);
        _years = PortfolioCalculator.availableYears(
          data,
          _clock.today(),
        ).reversed.toList();
        _isLoading = false;
        _errorMessage = null;
        _notify();
      },
      onError: (Object e) {
        _errorMessage = userMessage(e);
        _isLoading = false;
        _notify();
      },
    );
  }

  final InvestmentRepository _investments;
  final Clock _clock;
  late final StreamSubscription<PortfolioData> _sub;

  PortfolioData _data = PortfolioData.empty;
  PortfolioSummary _summary = PortfolioCalculator.summary(PortfolioData.empty);
  List<int> _years = const [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _disposed = false;

  PortfolioSummary get summary => _summary;
  List<int> get years => _years;
  bool get hasHoldings => _data.holdings.isNotEmpty;
  bool get hasActiveHoldings => _data.holdings.any((h) => !h.archived);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get currentYear => _clock.today().year;

  Future<bool> addHolding(HoldingInput input) async {
    try {
      await _investments.addHolding(input);
      _errorMessage = null;
      return true;
    } catch (e) {
      _errorMessage = userMessage(e);
      return false;
    } finally {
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
    unawaited(_sub.cancel());
    super.dispose();
  }
}
