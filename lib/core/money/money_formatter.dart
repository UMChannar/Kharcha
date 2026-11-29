import 'package:intl/intl.dart';

/// Formats paisa amounts as rupees using lakh grouping (Rs 1,23,456).
class MoneyFormatter {
  const MoneyFormatter._();

  static final NumberFormat _whole = NumberFormat('#,##,##0', 'en_US');

  static String format(int paisa, {bool showPaisa = false}) {
    final abs = paisa.abs();
    final rounded = showPaisa ? abs : (abs + 50) ~/ 100;
    final String body;
    if (showPaisa) {
      final fraction = (abs % 100).toString().padLeft(2, '0');
      body = '${_whole.format(abs ~/ 100)}.$fraction';
    } else {
      body = _whole.format(rounded);
    }
    return '${paisa < 0 && rounded > 0 ? '-' : ''}Rs $body';
  }

  static String formatSigned(int paisa, {bool showPaisa = false}) {
    final text = format(paisa, showPaisa: showPaisa);
    final isZero = text == 'Rs 0' || text == 'Rs 0.00';
    return paisa > 0 && !isZero ? '+$text' : text;
  }

  /// Plain editable text without grouping or symbol: 1250 -> "12.50", 1200 -> "12".
  static String formatPlain(int? paisa) {
    if (paisa == null) {
      return '';
    }
    final fraction = paisa % 100;
    return fraction == 0
        ? '${paisa ~/ 100}'
        : '${paisa ~/ 100}.${fraction.toString().padLeft(2, '0')}';
  }
}
