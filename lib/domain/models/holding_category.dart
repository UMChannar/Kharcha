enum HoldingCategory {
  etf('ETF'),
  pensionFund('Pension fund'),
  stock('Stock'),
  mutualFund('Mutual fund'),
  other('Other');

  const HoldingCategory(this.label);

  final String label;
}
