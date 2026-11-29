import 'package:flutter/foundation.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';

/// Active things a rule can point at, keyed by id with their display names.
@immutable
class AllocationTargets {
  const AllocationTargets({
    this.categories = const {},
    this.pots = const {},
    this.holdings = const {},
  });

  final Map<int, String> categories;
  final Map<int, String> pots;
  final Map<int, String> holdings;

  Map<int, String> forKind(AllocationKind kind) => switch (kind) {
    AllocationKind.bill => categories,
    AllocationKind.savings => pots,
    AllocationKind.investment => holdings,
  };

  /// Null when the target is missing or archived.
  String? labelFor(AllocationKind kind, int id) => forKind(kind)[id];
}
