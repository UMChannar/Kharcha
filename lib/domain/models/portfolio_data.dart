import 'package:flutter/foundation.dart';
import 'package:kharcha/data/db/app_database.dart';

@immutable
class PortfolioData {
  const PortfolioData({
    required this.holdings,
    required this.contributions,
    required this.dividends,
    required this.valuations,
  });

  static const PortfolioData empty = PortfolioData(
    holdings: [],
    contributions: [],
    dividends: [],
    valuations: [],
  );

  final List<Holding> holdings;
  final List<InvestmentContribution> contributions;
  final List<Dividend> dividends;
  final List<PortfolioValuation> valuations;
}
