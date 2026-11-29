import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';

extension AllocationRuleTarget on AllocationRule {
  /// The id the rule points at, taken from the column matching its kind.
  int? get targetId => switch (kind) {
    AllocationKind.bill => targetCategoryId,
    AllocationKind.savings => targetSavingsAccountId,
    AllocationKind.investment => targetHoldingId,
  };
}
