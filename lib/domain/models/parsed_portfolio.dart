import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/parsed_amount.dart';
import 'package:kharcha/domain/models/parsed_holding.dart';

class ParsedPortfolio {
  const ParsedPortfolio({
    this.holdings = const [],
    this.contributions = const [],
    this.dividends = const [],
    this.valuations = const {},
    this.sheetsRead = const [],
    this.warnings = const [],
    this.errors = const [],
  });

  final List<ParsedHolding> holdings;
  final List<ParsedAmount> contributions;
  final List<ParsedAmount> dividends;
  final Map<YearMonth, int> valuations;
  final List<String> sheetsRead;
  final List<String> warnings;
  final List<String> errors;

  bool get canImport => errors.isEmpty && holdings.isNotEmpty;
}
