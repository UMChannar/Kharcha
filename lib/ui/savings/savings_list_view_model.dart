import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_account_balance.dart';

class SavingsListViewModel extends ChangeNotifier {
  SavingsListViewModel({required SavingsRepository savings})
    : _savings = savings {
    _sub = savings.watchActiveWithBalances().listen(
      (items) {
        _pots = items;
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

  final SavingsRepository _savings;
  late final StreamSubscription<List<SavingsAccountBalance>> _sub;

  List<SavingsAccountBalance> _pots = const [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _disposed = false;

  List<SavingsAccountBalance> get pots => _pots;
  int get totalPaisa => _pots.fold(0, (sum, p) => sum + p.balancePaisa);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> createPot(String name) async {
    try {
      await _savings.createAccount(name);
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
