import 'package:flutter/material.dart';

class SavingsAccountEditorDialog extends StatefulWidget {
  const SavingsAccountEditorDialog({super.key, this.initialName});

  final String? initialName;

  static Future<String?> show(BuildContext context, {String? initialName}) {
    return showDialog<String>(
      context: context,
      builder: (_) => SavingsAccountEditorDialog(initialName: initialName),
    );
  }

  @override
  State<SavingsAccountEditorDialog> createState() =>
      _SavingsAccountEditorDialogState();
}

class _SavingsAccountEditorDialogState
    extends State<SavingsAccountEditorDialog> {
  late final TextEditingController _name;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.initialName ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialName == null ? 'New pot' : 'Rename pot'),
      content: TextField(
        controller: _name,
        autofocus: true,
        maxLength: 40,
        decoration: const InputDecoration(labelText: 'Name'),
        onChanged: (_) => setState(() {}),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _name.text.trim().isEmpty
              ? null
              : () => Navigator.of(context).pop(_name.text.trim()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
