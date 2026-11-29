import 'package:kharcha/core/errors/app_exception.dart';

/// Shared rules for user-entered names (categories, pots, holdings).
///
/// Names are compared in Dart rather than SQL because Dart's `toLowerCase`
/// is Unicode-aware, while SQLite's `lower()` only handles ASCII.
class NameRules {
  const NameRules._();

  static String validate(String name, {required int maxLength}) {
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed.length > maxLength) {
      throw AppException('Name must be 1 to $maxLength characters');
    }
    return trimmed;
  }

  static bool same(String a, String b) =>
      a.trim().toLowerCase() == b.trim().toLowerCase();

  /// Loose comparison key: lowercase letters and digits only, so
  /// "PSX — Alpha ETF" and "psx alpha etf" match.
  static String looseKey(String name) {
    final key = name.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');
    return key.isEmpty ? name.trim().toLowerCase() : key;
  }
}
