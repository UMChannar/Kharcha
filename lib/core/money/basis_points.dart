/// Percent values stored as integer basis points (1% = 100, 12.55% = 1255).
class BasisPoints {
  const BasisPoints._();

  static final RegExp _pattern = RegExp(r'^(\d{1,3})(?:\.(\d{1,2}))?$');

  /// "12.5" -> 1250. Null when empty, malformed, <= 0 or > 100%.
  static int? parse(String input) {
    final match = _pattern.firstMatch(input.trim());
    if (match == null) {
      return null;
    }
    final whole = int.parse(match.group(1)!);
    final fraction = int.parse((match.group(2) ?? '').padRight(2, '0'));
    final basisPoints = whole * 100 + fraction;
    return basisPoints > 0 && basisPoints <= 10000 ? basisPoints : null;
  }

  /// 1250 -> "12.5%", 1000 -> "10%".
  static String format(int basisPoints) {
    final whole = basisPoints ~/ 100;
    final fraction = basisPoints % 100;
    if (fraction == 0) {
      return '$whole%';
    }
    final digits = fraction
        .toString()
        .padLeft(2, '0')
        .replaceFirst(RegExp(r'0$'), '');
    return '$whole.$digits%';
  }

  /// Half-up rounding in integer maths.
  static int applyTo(int paisa, int basisPoints) =>
      (paisa * basisPoints + 5000) ~/ 10000;
}
