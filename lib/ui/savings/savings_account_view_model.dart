import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_account_balance.dart';

class SavingsAccountViewModel extends ChangeNotifier {
  SavingsAccountViewModel({
    required SavingsRepository savings,
    required int accountId,
  }) : _savings = savings,
       _accountId = accountId {
    _accountSub = savings.watchAccount(accountId).listen((value) {
      _account = value;
      _accountLoaded = true;
      _errorMessage = null;
      _notify();
    }, onError: _onError);
    _entriesSub = savings.watchEntries(accountId).listen((items) {
      _entriesByMonth = _group(items);
      _entriesLoaded = true;
      _notify();
    }, onError: _onError);
  }

  final SavingsRepository _savings;
  final int _accountId;
  late final StreamSubscription<SavingsAccountBalance?> _accountSub;
  late final StreamSubscription<List<SavingsEntry>> _entriesSub;

  SavingsAccountBalance? _account;
  List<(YearMonth, List<SavingsEntry>)> _entriesByMonth = const [];
  bool _accountLoaded = false;
  bool _entriesLoaded = false;
  bool _failed = false;
  String? _errorMessage;
  bool _disposed = false;

  SavingsAccountBalance? get account => _account;
  bool get isGone =>
      _accountLoaded && (_account == null || _account!.account.archived);
  List<(YearMonth, List<SavingsEntry>)> get entriesByMonth => _entriesByMonth;
  bool get isLoading => !_failed && !(_accountLoaded && _entriesLoaded);
  String? get errorMessage => _errorMessage;

  Future<bool> rename(String name) =>
      _run(() => _savings.renameAccount(_accountId, name));

  Future<bool> remove() => _run(() => _savings.removeAccount(_accountId));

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

  List<(YearMonth, List<SavingsEntry>)> _group(List<SavingsEntry> items) {
    final groups = <(YearMonth, List<SavingsEntry>)>[];
    for (final item in items) {
      final month = YearMonth.fromDate(item.entryDate);
      if (groups.isNotEmpty && groups.last.$1 == month) {
        groups.last.$2.add(item);
      } else {
        groups.add((month, [item]));
      }
    }
    return groups;
  }

  void _onError(Object error) {
    _errorMessage = userMessage(error);
    _failed = true;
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
    unawaited(_accountSub.cancel());
    unawaited(_entriesSub.cancel());
    super.dispose();
  }
}
