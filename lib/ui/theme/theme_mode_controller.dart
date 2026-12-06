import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class ThemeModeController extends ChangeNotifier {
  ThemeModeController({ThemeMode initial = ThemeMode.system}) : _mode = initial;

  ThemeMode _mode;
  bool _disposed = false;

  ThemeMode get mode => _mode;

  Future<void> load() async {
    try {
      final file = await _file();
      if (!await file.exists()) {
        return;
      }
      final raw = (await file.readAsString()).trim();
      final parsed = switch (raw) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        'system' => ThemeMode.system,
        _ => null,
      };
      if (parsed != null && parsed != _mode && !_disposed) {
        _mode = parsed;
        notifyListeners();
      }
    } catch (_) {
      // Ignore storage errors (e.g. in widget tests without path_provider).
    }
  }

  void setMode(ThemeMode mode) {
    if (_mode == mode) {
      return;
    }
    _mode = mode;
    notifyListeners();
    unawaited(_persist(mode));
  }

  Future<void> _persist(ThemeMode mode) async {
    try {
      final file = await _file();
      await file.writeAsString(mode.name);
    } catch (_) {
      // Ignore storage errors.
    }
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}/theme_mode.txt');
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
