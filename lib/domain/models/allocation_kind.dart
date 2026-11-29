enum AllocationKind {
  bill('Bills', 'Bills'),
  savings('Savings', 'Savings'),
  investment('Investments', 'Invest');

  const AllocationKind(this.label, this.shortLabel);

  final String label;
  final String shortLabel;
}
