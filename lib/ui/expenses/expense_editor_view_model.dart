import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';

class ExpenseEditorViewModel extends ChangeNotifier {
  ExpenseEditorViewModel({
    required ExpenseRepository expenseRepo,
    required CategoryRepository categoryRepo,
    required Clock clock,
    Expense? existing,
  }) : _expenses = expenseRepo,
       _categoryRepository = categoryRepo,
       _existing = existing,
       amountPaisa = existing?.amountPaisa,
       categoryId = existing?.categoryId,
       note = existing?.note ?? '',
       date = existing?.spentOn ?? clock.today() {
    unawaited(_load());
  }

  final ExpenseRepository _expenses;
  final CategoryRepository _categoryRepository;
  final Expense? _existing;

  int? amountPaisa;
  int? categoryId;
  String note;
  DateTime date;
  List<ExpenseCategory> categories = const [];
  bool isSaving = false;
  String? errorMessage;

  bool get isEditing => _existing != null;
  bool get canSave => !isSaving && (amountPaisa ?? 0) > 0 && categoryId != null;

  Future<void> _load() async {
    try {
      categories = await _categoryRepository.getActive();
      final existingCategoryId = _existing?.categoryId;
      if (existingCategoryId != null &&
          !categories.any((c) => c.id == existingCategoryId)) {
        final archived = await _categoryRepository.getById(existingCategoryId);
        if (archived != null) {
          categories = [...categories, archived];
        }
      }
      if (categoryId == null) {
        final latest = await _expenses.latest();
        final lastId = latest?.category.id;
        if (lastId != null && categories.any((c) => c.id == lastId)) {
          categoryId = lastId;
        } else if (categories.isNotEmpty) {
          categoryId = categories.first.id;
        }
      }
    } catch (e) {
      errorMessage = userMessage(e);
    }
    _notify();
  }

  bool _disposed = false;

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

  void setAmount(int? paisa) {
    amountPaisa = paisa;
    notifyListeners();
  }

  void setCategory(int id) {
    categoryId = id;
    notifyListeners();
  }

  void setNote(String value) {
    note = value;
  }

  void setDate(DateTime value) {
    date = value;
    notifyListeners();
  }

  Future<bool> save() async {
    if (!canSave) {
      return false;
    }
    isSaving = true;
    errorMessage = null;
    notifyListeners();
    try {
      final existing = _existing;
      if (existing == null) {
        await _expenses.add(
          amountPaisa: amountPaisa!,
          categoryId: categoryId!,
          note: note,
          spentOn: date,
        );
      } else {
        await _expenses.update(
          existing.copyWith(
            amountPaisa: amountPaisa!,
            categoryId: categoryId!,
            note: Value(note),
            spentOn: date,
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
    final existing = _existing;
    if (existing == null) {
      return false;
    }
    try {
      await _expenses.delete(existing.id);
      return true;
    } catch (e) {
      errorMessage = userMessage(e);
      _notify();
      return false;
    }
  }
}
