import 'package:flutter/foundation.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';

@immutable
class AllocationRuleInput {
  const AllocationRuleInput({
    required this.name,
    required this.kind,
    required this.amountType,
    this.fixedAmountPaisa,
    this.percentBasisPoints,
    required this.targetId,
  });

  final String name;
  final AllocationKind kind;
  final AllocationAmountType amountType;
  final int? fixedAmountPaisa;
  final int? percentBasisPoints;
  final int targetId;
}
