import 'package:flutter/material.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class HoldingEditorDialog extends StatefulWidget {
  const HoldingEditorDialog({super.key, this.existing});

  final Holding? existing;

  static Future<HoldingInput?> show(BuildContext context, {Holding? existing}) {
    return showDialog<HoldingInput>(
      context: context,
      builder: (_) => HoldingEditorDialog(existing: existing),
    );
  }

  @override
  State<HoldingEditorDialog> createState() => _HoldingEditorDialogState();
}

class _HoldingEditorDialogState extends State<HoldingEditorDialog> {
  late final TextEditingController _name;
  late final TextEditingController _notes;
  late HoldingCategory _category;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.name ?? '');
    _notes = TextEditingController(text: widget.existing?.notes ?? '');
    _category = widget.existing?.category ?? HoldingCategory.stock;
  }

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'New holding' : 'Edit holding'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              maxLength: 60,
              decoration: const InputDecoration(labelText: 'Name'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: AppSpacing.m),
            DropdownButtonFormField<HoldingCategory>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: [
                for (final c in HoldingCategory.values)
                  DropdownMenuItem(value: c, child: Text(c.label)),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _category = value);
                }
              },
            ),
            const SizedBox(height: AppSpacing.m),
            TextField(
              controller: _notes,
              maxLength: 200,
              decoration: const InputDecoration(labelText: 'Notes (optional)'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _name.text.trim().isEmpty
              ? null
              : () => Navigator.of(context).pop(
                  HoldingInput(
                    name: _name.text.trim(),
                    category: _category,
                    notes: _notes.text,
                  ),
                ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
