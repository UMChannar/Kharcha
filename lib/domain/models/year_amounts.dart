import 'package:flutter/foundation.dart';

@immutable
class YearAmounts {
  const YearAmounts({required this.carriedInPaisa, required this.monthsPaisa});

  final int carriedInPaisa;

  /// Twelve entries, January to December.
  final List<int> monthsPaisa;

  int get totalPaisa => carriedInPaisa + monthsPaisa.fold(0, (a, b) => a + b);
}
