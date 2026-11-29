import 'package:flutter/foundation.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/year_amounts.dart';

@immutable
class HoldingYearRow {
  const HoldingYearRow({required this.holding, required this.amounts});

  final Holding holding;
  final YearAmounts amounts;
}
