import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/money/basis_points.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/allocation_rule_target.dart';
import 'package:kharcha/domain/models/allocation_targets.dart';

class AllocationRuleEditorViewModel extends ChangeNotifier {
  AllocationRuleEditorViewModel({required this._rules, this.ruleId}) {
    unawaited(_load());
  }

  final AllocationRuleRepository _rules;
  final int? ruleId;

  AllocationTargets _targets = const AllocationTargets();
  int? _removedTargetId;
  AllocationKind? _removedTargetKind;
  String _name = '';
  AllocationKind _kind = AllocationKind.bill;
  AllocationAmountType _amountType = AllocationAmountType.fixed;
  int? _fixedPaisa;
  String _percentText = '';
  int? _targetId;
  bool _isLoaded = false;
  bool _isSaving = false;
  String? _errorMessage;
  bool _disposed = false;

  bool get isEditing => ruleId != null;
  String get name => _name;
  AllocationKind get kind => _kind;
  AllocationAmountType get amountType => _amountType;
  int? get fixedPaisa => _fixedPaisa;
  String get percentText => _percentText;
  int? get basisPoints => BasisPoints.parse(_percentText);
  int? get targetId => _targetId;
  bool get isLoaded => _isLoaded;
  bool get isSaving => _isSaving;
  String? get errorMessage => _errorMessage;

  String? get percentError =>
      _percentText.trim().isNotEmpty && basisPoints == null
      ? 'Enter 0.01 to 100'
      : null;

  /// Active targets for the current kind. When editing a rule whose target
  /// was removed, that target is listed last with a "(removed)" suffix.
  List<MapEntry<int, String>> get targetOptions {
    final options = _targets.forKind(_kind).entries.toList();
    final removed = _removedTargetId;
    if (removed != null &&
        _removedTargetKind == _kind &&
        !_targets.forKind(_kind).containsKey(removed)) {
      options.add(MapEntry(removed, 'Previous target (removed)'));
    }
    return options;
  }

  bool get _targetIsActive =>
      _targetId != null && _targets.labelFor(_kind, _targetId!) != null;

  bool get _amountIsValid => _amountType == AllocationAmountType.fixed
      ? (_fixedPaisa ?? 0) > 0
      : basisPoints != null;

  bool get canSave =>
      _isLoaded &&
      !_isSaving &&
      _name.trim().isNotEmpty &&
      _amountIsValid &&
      _targetIsActive;

  Future<void> _load() async {
    try {
      _targets = await _rules.getActiveTargets();
      final id = ruleId;
      if (id != null) {
        final rule = await _rules.getById(id);
        if (rule != null) {
          _name = rule.name;
          _kind = rule.kind;
          _amountType = rule.amountType;
          _fixedPaisa = rule.fixedAmountPaisa;
          final bp = rule.percentBasisPoints;
          _percentText = bp == null
              ? ''
              : BasisPoints.format(bp).replaceAll('%', '');
          _targetId = rule.targetId;
          if (_targetId != null &&
              _targets.labelFor(_kind, _targetId!) == null) {
            _removedTargetId = _targetId;
            _removedTargetKind = _kind;
          }
        }
      }
    } catch (e) {
      _errorMessage = userMessage(e);
    }
    _isLoaded = true;
    _notify();
  }

  void setName(String value) {
    _name = value;
    _notify();
  }

  void setKind(AllocationKind value) {
    if (value == _kind) {
      return;
    }
    _kind = value;
    _targetId = null;
    _notify();
  }

  void setAmountType(AllocationAmountType value) {
    _amountType = value;
    _notify();
  }

  void setFixedAmount(int? paisa) {
    _fixedPaisa = paisa;
    _notify();
  }

  void setPercentText(String value) {
    _percentText = value;
    _notify();
  }

  void setTarget(int? id) {
    _targetId = id;
    _notify();
  }

  AllocationRuleInput _input() => AllocationRuleInput(
    name: _name,
    kind: _kind,
    amountType: _amountType,
    fixedAmountPaisa: _amountType == AllocationAmountType.fixed
        ? _fixedPaisa
        : null,
    percentBasisPoints: _amountType == AllocationAmountType.percentOfSalary
        ? basisPoints
        : null,
    targetId: _targetId!,
  );

  Future<bool> save() async {
    if (!canSave) {
      return false;
    }
    _isSaving = true;
    _errorMessage = null;
    _notify();
    try {
      final id = ruleId;
      if (id == null) {
        await _rules.add(_input());
      } else {
        await _rules.update(id, _input());
      }
      return true;
    } catch (e) {
      _errorMessage = userMessage(e);
      return false;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  Future<bool> delete() async {
    final id = ruleId;
    if (id == null) {
      return false;
    }
    try {
      await _rules.delete(id);
      return true;
    } catch (e) {
      _errorMessage = userMessage(e);
      _notify();
      return false;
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
    super.dispose();
  }
}
