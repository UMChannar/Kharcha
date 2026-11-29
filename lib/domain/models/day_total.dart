import 'package:flutter/foundation.dart';

@immutable
class DayTotal {
  const DayTotal({
    required this.day,
    required this.totalPaisa,
    required this.count,
  });

  final DateTime day;
  final int totalPaisa;
  final int count;
}
