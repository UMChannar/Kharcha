import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';

class CategoryListViewModel extends ChangeNotifier {
  CategoryListViewModel(this._repository) {
    _sub = _repository.watchActive().listen(
      (items) {
        _categories = items;
        _isLoading = false;
        notifyListeners();
      },
      onError: (Object e) {
        _errorMessage = userMessage(e);
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  final CategoryRepository _repository;
  late final StreamSubscription<List<ExpenseCategory>> _sub;

  List<ExpenseCategory> _categories = const [];
  bool _isLoading = true;
  String? _errorMessage;

  List<ExpenseCategory> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> add(String name, String iconKey, int paletteIndex) =>
      _run(() => _repository.add(name, iconKey, paletteIndex));

  Future<bool> update(
    int id, {
    required String name,
    required String iconKey,
    required int paletteIndex,
  }) => _run(
    () => _repository.update(
      id,
      name: name,
      iconKey: iconKey,
      paletteIndex: paletteIndex,
    ),
  );

  Future<bool> deleteOrArchive(int id) =>
      _run(() => _repository.deleteOrArchive(id));

  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
      _errorMessage = null;
      return true;
    } catch (e) {
      _errorMessage = userMessage(e);
      return false;
    } finally {
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    unawaited(_sub.cancel());
    super.dispose();
  }
}
