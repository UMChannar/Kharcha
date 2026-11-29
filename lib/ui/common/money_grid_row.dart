import 'package:flutter/foundation.dart';

@immutable
class MoneyGridRow {
  const MoneyGridRow({required this.label, required this.paisa});

  final String label;
  final List<int> paisa;
}
