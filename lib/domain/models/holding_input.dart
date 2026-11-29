import 'package:flutter/foundation.dart';
import 'package:kharcha/domain/models/holding_category.dart';

@immutable
class HoldingInput {
  const HoldingInput({required this.name, required this.category, this.notes});

  final String name;
  final HoldingCategory category;
  final String? notes;
}
