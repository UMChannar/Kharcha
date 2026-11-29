import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_parser.dart';

class AmountInputField extends StatelessWidget {
  const AmountInputField({
    super.key,
    required this.onChanged,
    this.controller,
    this.autofocus = false,
    this.label = 'Amount',
    this.allowZero = false,
  });

  final ValueChanged<int?> onChanged;
  final TextEditingController? controller;
  final bool autofocus;
  final String label;
  final bool allowZero;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(labelText: label, prefixText: 'Rs '),
      validator: (value) {
        final paisa = MoneyParser.parseToPaisa(
          value ?? '',
          allowZero: allowZero,
        );
        if (paisa == null || (paisa <= 0 && !allowZero)) {
          return 'Enter a valid amount';
        }
        return null;
      },
      onChanged: (value) =>
          onChanged(MoneyParser.parseToPaisa(value, allowZero: allowZero)),
    );
  }
}
