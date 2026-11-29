class ImportResult {
  const ImportResult({
    required this.holdingsCreated,
    required this.holdingsRestored,
    required this.contributions,
    required this.dividends,
    required this.valuations,
    required this.previousRecordsReplaced,
  });

  final int holdingsCreated;
  final int holdingsRestored;
  final int contributions;
  final int dividends;
  final int valuations;
  final int previousRecordsReplaced;
}
