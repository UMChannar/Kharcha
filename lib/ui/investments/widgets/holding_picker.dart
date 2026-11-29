import 'package:flutter/material.dart';
import 'package:kharcha/data/db/app_database.dart';

class HoldingPicker extends StatelessWidget {
  const HoldingPicker({
    super.key,
    required this.holdings,
    required this.value,
    required this.onChanged,
  });

  final List<Holding> holdings;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: holdings.any((h) => h.id == value) ? value : null,
      decoration: const InputDecoration(labelText: 'Holding'),
      items: [
        for (final h in holdings)
          DropdownMenuItem(
            value: h.id,
            child: Text(h.archived ? '${h.name} (archived)' : h.name),
          ),
      ],
      onChanged: onChanged,
    );
  }
}
