class PercentFormatter {
  const PercentFormatter._();

  static const String blank = '–';

  static String format(
    double? fraction, {
    int decimals = 2,
    bool signed = false,
  }) {
    if (fraction == null) {
      return blank;
    }
    var text = (fraction * 100).toStringAsFixed(decimals);
    final isZero = double.parse(text) == 0;
    if (isZero) {
      text = text.replaceFirst('-', '');
    }
    return '${signed && fraction > 0 && !isZero ? '+' : ''}$text%';
  }
}
