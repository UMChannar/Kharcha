import 'package:flutter/foundation.dart';
import 'package:kharcha/data/db/app_database.dart';

@immutable
class ExpenseWithCategory {
  const ExpenseWithCategory({required this.expense, required this.category});

  final Expense expense;
  final ExpenseCategory category;
}
