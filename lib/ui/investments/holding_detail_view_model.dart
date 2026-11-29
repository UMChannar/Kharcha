import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/domain/models/holding_summary_row.dart';
import 'package:kharcha/domain/models/portfolio_data.dart';
import 'package:kharcha/domain/portfolio_calculator.dart';

class HoldingDetailViewModel extends ChangeNotifier {
  HoldingDetailViewModel({
    required this._investments,
    required this._holdingId,
  }) {
    _sub = _investments.watchPortfolioData().listen(
      _onData,
      onError: (Object e) {
        _errorMessage = userMessage(e);
        _failed = true;
        _notify();
      },
    );
  }

  final InvestmentRepository _investments;
  final int _holdingId;
  late final StreamSubscription<PortfolioData> _sub;

  Holding? _holding;
  HoldingSummaryRow? _summaryRow;
  List<InvestmentContribution> _contributions = const [];
  List<Dividend> _dividends = const [];
  bool _loaded = false;
  bool _failed = false;
  bool _removed = false;
  String? _errorMessage;
  bool _disposed = false;

  Holding? get holding => _holding;
  HoldingSummaryRow? get summaryRow => _summaryRow;
  List<InvestmentContribution> get contributions => _contributions;
  List<Dividend> get dividends => _dividends;
  bool get isGone => _removed || (_loaded && _holding == null);
  bool get isLoading => !_failed && !_loaded;
  String? get errorMessage => _errorMessage;

  void _onData(PortfolioData data) {
    final matches = data.holdings.where((h) => h.id == _holdingId);
    _holding = matches.isEmpty ? null : matches.first;
    if (_holding != null) {
      final rows = PortfolioCalculator.summary(data).rows
          .where((r) => r.holding.id == _holdingId);
      _summaryRow = rows.isEmpty ? null : rows.first;
      _contributions =
          data.contributions.where((c) => c.holdingId == _holdingId).toList()
            ..sort((a, b) {
              final byDate = b.contributedOn.compareTo(a.contributedOn);
              return byDate != 0 ? byDate : b.id.compareTo(a.id);
            });
      _dividends =
          data.dividends.where((d) => d.holdingId == _holdingId).toList()
            ..sort((a, b) {
              final byDate = b.receivedOn.compareTo(a.receivedOn);
              return byDate != 0 ? byDate : b.id.compareTo(a.id);
            });
    }
    _loaded = true;
    _errorMessage = null;
    _notify();
  }

  Future<bool> update(HoldingInput input) =>
      _run(() => _investments.updateHolding(_holdingId, input));

  Future<bool> remove() async {
    final ok = await _run(() => _investments.removeHolding(_holdingId));
    if (ok) {
      _removed = true;
      _notify();
    }
    return ok;
  }

  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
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
