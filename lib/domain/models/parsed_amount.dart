class ParsedAmount {
  const ParsedAmount({
    required this.holdingName,
    required this.date,
    required this.paisa,
  });

  final String holdingName;
  final DateTime date;
  final int paisa;
}
