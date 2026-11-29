class XlsxCell {
  const XlsxCell({this.text, this.number, this.isFormula = false});

  final String? text;
  final double? number;
  final bool isFormula;

  double? get literalNumber => isFormula ? null : number;

  String? get displayText => text?.trim();

  bool get isBlank => number == null && (text == null || text!.trim().isEmpty);
}
