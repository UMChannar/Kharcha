import 'package:flutter/foundation.dart';
import 'package:kharcha/data/db/app_database.dart';

@immutable
class SavingsAccountBalance {
  const SavingsAccountBalance({
    required this.account,
    required this.balancePaisa,
  });

  final SavingsAccount account;
  final int balancePaisa;
}
