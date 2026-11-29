import 'package:kharcha/domain/models/parsed_holding.dart';

class ImportHoldingPlan {
  const ImportHoldingPlan({
    required this.parsed,
    required this.investedPaisa,
    required this.dividendsPaisa,
    this.targetHoldingId,
    this.targetName,
    this.targetArchived = false,
    this.locked = false,
  });

  final ParsedHolding parsed;
  final int investedPaisa;
  final int dividendsPaisa;

  /// Null means a new holding is created.
  final int? targetHoldingId;
  final String? targetName;
  final bool targetArchived;

  /// True when the name matched an existing holding exactly.
  final bool locked;
}
