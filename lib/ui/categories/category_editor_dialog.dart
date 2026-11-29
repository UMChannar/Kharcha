import 'package:flutter/material.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/category_icons.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

typedef CategoryEditorResult = ({
  String name,
  String iconKey,
  int paletteIndex,
});

class CategoryEditorDialog extends StatefulWidget {
  const CategoryEditorDialog({super.key, this.existing});

  final ExpenseCategory? existing;

  static Future<CategoryEditorResult?> show(
    BuildContext context, {
    ExpenseCategory? existing,
  }) {
    return showDialog<CategoryEditorResult>(
      context: context,
      builder: (_) => CategoryEditorDialog(existing: existing),
    );
  }

  @override
  State<CategoryEditorDialog> createState() => _CategoryEditorDialogState();
}

class _CategoryEditorDialogState extends State<CategoryEditorDialog> {
  late final TextEditingController _name;
  late String _iconKey;
  late int _paletteIndex;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.name ?? '');
    _iconKey = widget.existing?.iconKey ?? 'other';
    _paletteIndex = widget.existing?.paletteIndex ?? 0;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    return AlertDialog(
      title: Text(widget.existing == null ? 'New category' : 'Edit category'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              maxLength: 40,
              decoration: const InputDecoration(labelText: 'Name'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: AppSpacing.m),
            Wrap(
              spacing: AppSpacing.s,
              runSpacing: AppSpacing.s,
              children: [
                for (final key in CategoryIcons.all.keys)
                  InkResponse(
                    onTap: () => setState(() => _iconKey = key),
                    child: Icon(
                      CategoryIcons.of(key),
                      color: key == _iconKey
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outline,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            Wrap(
              spacing: AppSpacing.s,
              runSpacing: AppSpacing.s,
              children: [
                for (var i = 0; i < colors.categoryPalette.length; i++)
                  InkResponse(
                    onTap: () => setState(() => _paletteIndex = i),
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 2,
                          color: i == _paletteIndex
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: colors.categoryColor(i),
                        child: i == _paletteIndex
                            ? Icon(
                                Icons.check,
                                size: 16,
                                color: Theme.of(context).colorScheme.surface,
                              )
                            : null,
                      ),
                    ),
                  ),
              ],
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
              : () => Navigator.of(context).pop((
                  name: _name.text.trim(),
                  iconKey: _iconKey,
                  paletteIndex: _paletteIndex,
                )),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
