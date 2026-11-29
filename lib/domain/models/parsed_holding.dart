import 'package:kharcha/domain/models/holding_category.dart';

class ParsedHolding {
  const ParsedHolding({required this.name, required this.category});

  final String name;
  final HoldingCategory category;
}
