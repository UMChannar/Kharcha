import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';

class SavingsEntryEditorViewModel extends ChangeNotifier {
  SavingsEntryEditorViewModel({
    required this._savings,
    required Clock clock,
    required this._accountId,
    required this.kind,
    this.entryId,
  }) : date = clock.today() {
    unawaited(_load());
  }

  final SavingsRepository _savings;
  final int _accountId;
  final SavingsEntryKind kind;
  final int? entryId;

  SavingsEntry? _existing;
  int? amountPaisa;
  String note = '';
  DateTime date;
  int availablePaisa = 0;
  bool isLoaded = false;
  bool isSaving = false;
  String? errorMessage;
  bool _disposed = false;

  bool get isEditing => entryId != null;
  bool get canSave =>
      isLoaded &&
      !isSaving &&
      (amountPaisa ?? 0) > 0 &&
      (entryId == null || _existing != null);
  SavingsEntry? get existing => _existing;

  Future<void> _load() async {
    try {
      var balance = await _savings.getBalance(_accountId);
      final id = entryId;
      if (id != null) {
        final entry = await _savings.getEntry(id);
        if (entry != null) {
          _existing = entry;
          amountPaisa = entry.amountPaisa;
          note = entry.note ?? '';
          date = entry.entryDate;
          if (entry.kind == SavingsEntryKind.withdrawal) {
            balance += entry.amountPaisa;
          }
        }
      }
      availablePaisa = balance;
    } catch (e) {
      errorMessage = userMessage(e);
    }
    isLoaded = true;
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
      final existing = _existing;
      if (existing == null) {
        await _savings.addEntry(
          accountId: _accountId,
          kind: kind,
          amountPaisa: amountPaisa!,
          entryDate: date,
          note: note,
        );
      } else {
        await _savings.updateEntry(
          existing.copyWith(
            amountPaisa: amountPaisa!,
            entryDate: date,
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
    final id = entryId;
    if (id == null) {
      return false;
    }
    try {
      await _savings.deleteEntry(id);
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
