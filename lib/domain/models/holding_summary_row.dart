import 'package:flutter/foundation.dart';
import 'package:kharcha/data/db/app_database.dart';

@immutable
class HoldingSummaryRow {
  const HoldingSummaryRow({
    required this.holding,
    required this.investedPaisa,
    required this.share,
    required this.dividendsPaisa,
  });

  final Holding holding;
  final int investedPaisa;
  final double share;
  final int dividendsPaisa;
}
