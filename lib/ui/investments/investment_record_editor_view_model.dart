import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/investment_record_kind.dart';

class InvestmentRecordEditorViewModel extends ChangeNotifier {
  InvestmentRecordEditorViewModel({
    required this._investments,
    required Clock clock,
    required this.kind,
    this.recordId,
    int? initialHoldingId,
  }) : holdingId = initialHoldingId,
       date = clock.today() {
    unawaited(_load());
  }

  final InvestmentRepository _investments;
  final InvestmentRecordKind kind;
  final int? recordId;

  InvestmentContribution? _contribution;
  Dividend? _dividend;
  int? holdingId;
  int? amountPaisa;
  String note = '';
  DateTime date;
  List<Holding> holdings = const [];
  bool isLoaded = false;
  bool isSaving = false;
  String? errorMessage;
  bool _disposed = false;

  bool get isEditing => recordId != null;
  bool get _hasRecord => _contribution != null || _dividend != null;
  bool get canSave =>
      isLoaded &&
      !isSaving &&
      (amountPaisa ?? 0) > 0 &&
      holdingId != null &&
      (recordId == null || _hasRecord);

  Future<void> _load() async {
    try {
      holdings = await _investments.getActiveHoldings();
      final id = recordId;
      if (id != null) {
        if (kind == InvestmentRecordKind.contribution) {
          _contribution = await _investments.getContribution(id);
        } else {
          _dividend = await _investments.getDividend(id);
        }
        final contribution = _contribution;
        final dividend = _dividend;
        if (contribution != null) {
          holdingId = contribution.holdingId;
          amountPaisa = contribution.amountPaisa;
          note = contribution.note ?? '';
          date = contribution.contributedOn;
        } else if (dividend != null) {
          holdingId = dividend.holdingId;
          amountPaisa = dividend.amountPaisa;
          note = dividend.note ?? '';
          date = dividend.receivedOn;
        }
        final current = holdingId;
        if (current != null && !holdings.any((h) => h.id == current)) {
          final archived = await _investments.getHolding(current);
          if (archived != null) {
            holdings = [...holdings, archived];
          }
        }
      } else if (holdingId == null && holdings.length == 1) {
        holdingId = holdings.first.id;
      }
    } catch (e) {
      errorMessage = userMessage(e);
    }
    isLoaded = true;
    _notify();
  }

  void setHolding(int? id) {
    holdingId = id;
    _notify();
  }

  void setAmount(int? paisa) {
    amountPaisa = paisa;
    _notify();
  }

  void setNote(String value) {
    note = value;
  }

  void setDate(DateTime value) {
    date = value;
    _notify();
  }

  Future<bool> save() async {
    if (!canSave) {
      return false;
    }
    isSaving = true;
    errorMessage = null;
    _notify();
    try {
      final contribution = _contribution;
      final dividend = _dividend;
      if (kind == InvestmentRecordKind.contribution) {
        if (contribution == null) {
          await _investments.addContribution(
            holdingId: holdingId!,
            amountPaisa: amountPaisa!,
            contributedOn: date,
            note: note,
          );
        } else {
          await _investments.updateContribution(
            contribution.copyWith(
              holdingId: holdingId!,
              amountPaisa: amountPaisa!,
              contributedOn: date,
              note: Value(note),
            ),
          );
        }
      } else if (dividend == null) {
        await _investments.addDividend(
          holdingId: holdingId!,
          amountPaisa: amountPaisa!,
          receivedOn: date,
          note: note,
        );
      } else {
        await _investments.updateDividend(
          dividend.copyWith(
            holdingId: holdingId!,
            amountPaisa: amountPaisa!,
            receivedOn: date,
            note: Value(note),
          ),
        );
      }
      return true;
    } catch (e) {
      errorMessage = userMessage(e);
      return false;
    } finally {
      isSaving = false;
      _notify();
    }
  }

  Future<bool> delete() async {
    final id = recordId;
    if (id == null) {
      return false;
    }
    try {
      if (kind == InvestmentRecordKind.contribution) {
        await _investments.deleteContribution(id);
      } else {
        await _investments.deleteDividend(id);
      }
      return true;
    } catch (e) {
      errorMessage = userMessage(e);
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
