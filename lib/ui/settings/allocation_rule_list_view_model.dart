import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_target.dart';
import 'package:kharcha/domain/models/allocation_targets.dart';

class AllocationRuleListViewModel extends ChangeNotifier {
  AllocationRuleListViewModel({required this._rules}) {
    _rulesSub = _rules.watchAll().listen((items) {
      _all = items;
      _rulesLoaded = true;
      _errorMessage = null;
      _notify();
    }, onError: _onError);
    _targetsSub = _rules.watchActiveTargets().listen((items) {
      _targets = items;
      _targetsLoaded = true;
      _notify();
    }, onError: _onError);
  }

  final AllocationRuleRepository _rules;
  late final StreamSubscription<List<AllocationRule>> _rulesSub;
  late final StreamSubscription<AllocationTargets> _targetsSub;

  List<AllocationRule> _all = const [];
  AllocationTargets _targets = const AllocationTargets();
  bool _rulesLoaded = false;
  bool _targetsLoaded = false;
  String? _errorMessage;
  bool _disposed = false;

  bool get isLoading => !(_rulesLoaded && _targetsLoaded);
  bool get isEmpty => _all.isEmpty;
  String? get errorMessage => _errorMessage;

  List<AllocationRule> rulesFor(AllocationKind kind) =>
      _all.where((r) => r.kind == kind).toList();

  /// Null when the rule points at something that was removed.
  String? labelFor(AllocationRule rule) {
    final id = rule.targetId;
    return id == null ? null : _targets.labelFor(rule.kind, id);
  }

  Future<void> setActive(AllocationRule rule, bool active) async {
    try {
      await _rules.setActive(rule.id, active);
    } catch (e) {
      _errorMessage = userMessage(e);
      _notify();
    }
  }

  void _onError(Object error) {
    _errorMessage = userMessage(error);
    _rulesLoaded = true;
    _targetsLoaded = true;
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
    unawaited(_rulesSub.cancel());
    unawaited(_targetsSub.cancel());
    super.dispose();
  }
}
