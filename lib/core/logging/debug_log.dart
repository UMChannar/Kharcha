import 'package:flutter/foundation.dart';

/// Debug-only logging. Never pass amounts, notes, names, or category names.
void debugLog(String message) {
  assert(() {
    debugPrint(message);
    return true;
  }());
}
