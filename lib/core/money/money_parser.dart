class MoneyParser {
  const MoneyParser._();

  static const int maxRupees = 10000000000;

  static final RegExp _western = RegExp(r'^\d{1,3}(,\d{3})+$');
  static final RegExp _lakh = RegExp(r'^\d{1,2}(,\d{2})*,\d{3}$');

  static int? parseToPaisa(String input, {bool allowZero = false}) {
    var text = input.trim();
    if (text.toLowerCase().startsWith('rs')) {
      text = text.substring(2);
      if (text.startsWith('.')) {
        text = text.substring(1);
      }
    }
    text = text.replaceAll(RegExp(r'\s'), '');
    final dot = text.indexOf('.');
    if (dot >= 0 && text.indexOf(',', dot) >= 0) {
      return null;
    }
    if (text.contains(',')) {
      final whole = text.split('.').first;
      if (!_western.hasMatch(whole) && !_lakh.hasMatch(whole)) {
        return null;
      }
      text = text.replaceAll(',', '');
    }
    if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(text)) {
      return null;
    }
    final parts = text.split('.');
    final rupees = int.tryParse(parts[0]);
    if (rupees == null || rupees > maxRupees) {
      return null;
    }
    final fraction = parts.length == 2
        ? int.parse(parts[1].padRight(2, '0'))
        : 0;
    final paisa = rupees * 100 + fraction;
    if (paisa > maxRupees * 100) {
      return null;
    }
    return paisa > 0 || allowZero ? paisa : null;
  }
}
