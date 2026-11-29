import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/import_holding_plan.dart';
import 'package:kharcha/domain/models/parsed_amount.dart';

class ImportPlan {
  const ImportPlan({
    required this.holdings,
    required this.contributions,
    required this.dividends,
    required this.valuationsToWrite,
    required this.valuationsKept,
    required this.previousImportCount,
    required this.warnings,
    required this.totalInvestedPaisa,
    required this.totalDividendsPaisa,
  });

  final List<ImportHoldingPlan> holdings;
  final List<ParsedAmount> contributions;
  final List<ParsedAmount> dividends;
  final Map<YearMonth, int> valuationsToWrite;
  final List<YearMonth> valuationsKept;
  final int previousImportCount;
  final List<String> warnings;
  final int totalInvestedPaisa;
  final int totalDividendsPaisa;
}
