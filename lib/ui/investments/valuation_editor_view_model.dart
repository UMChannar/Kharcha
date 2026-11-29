import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';

class ValuationEditorViewModel extends ChangeNotifier {
  ValuationEditorViewModel({
    required this._investments,
    required Clock clock,
    required YearMonth initialMonth,
  }) : maxMonth = YearMonth.fromDate(clock.today()),
       month = initialMonth {
    unawaited(_loadMonth(initialMonth));
  }

  final InvestmentRepository _investments;
  final YearMonth maxMonth;

  YearMonth month;
  int? existingPaisa;
  int? amountPaisa;
  bool isLoaded = false;
  bool isSaving = false;
  String? errorMessage;
  bool _disposed = false;

  bool get canSave => isLoaded && !isSaving && amountPaisa != null;

  Future<void> setMonth(YearMonth value) async {
    month = value;
    isLoaded = false;
    errorMessage = null;
    _notify();
    await _loadMonth(value);
  }

  Future<void> _loadMonth(YearMonth target) async {
    int? value;
    try {
      value = await _investments.getValuation(target);
    } catch (e) {
      errorMessage = userMessage(e);
    }
    if (target != month) {
      return;
    }
    existingPaisa = value;
    amountPaisa = value;
    isLoaded = true;
    _notify();
  }

  Future<bool> save() async {
    if (!canSave) {
      return false;
    }
    return _write(amountPaisa);
  }

  Future<bool> clear() => _write(null);

  Future<bool> _write(int? paisa) async {
    isSaving = true;
    errorMessage = null;
    _notify();
    try {
      await _investments.setValuation(month, paisa);
      return true;
    } catch (e) {
      errorMessage = userMessage(e);
      return false;
    } finally {
      isSaving = false;
      _notify();
    }
  }

  void setAmount(int? paisa) {
    amountPaisa = paisa;
    _notify();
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
