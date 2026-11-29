import 'package:flutter/foundation.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';

@immutable
class SalaryDraftLine {
  const SalaryDraftLine({
    required this.ruleId,
    required this.name,
    required this.kind,
    required this.targetId,
    required this.targetLabel,
    required this.percentBasisPoints,
    required this.amountPaisa,
    required this.included,
    this.manuallyEdited = false,
  });

  final int ruleId;
  final String name;
  final AllocationKind kind;
  final int targetId;
  final String? targetLabel;
  final int? percentBasisPoints;
  final int amountPaisa;
  final bool included;
  final bool manuallyEdited;

  bool get targetAvailable => targetLabel != null;

  SalaryDraftLine copyWith({
    int? amountPaisa,
    bool? included,
    bool? manuallyEdited,
  }) {
    return SalaryDraftLine(
      ruleId: ruleId,
      name: name,
      kind: kind,
      targetId: targetId,
      targetLabel: targetLabel,
      percentBasisPoints: percentBasisPoints,
      amountPaisa: amountPaisa ?? this.amountPaisa,
      included: included ?? this.included,
      manuallyEdited: manuallyEdited ?? this.manuallyEdited,
    );
  }
}
