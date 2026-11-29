import 'package:flutter/foundation.dart';
import 'package:kharcha/data/db/app_database.dart';

@immutable
class CategoryTotal {
  const CategoryTotal({
    required this.category,
    required this.totalPaisa,
    required this.share,
  });

  final ExpenseCategory category;
  final int totalPaisa;
  final double share;
}
