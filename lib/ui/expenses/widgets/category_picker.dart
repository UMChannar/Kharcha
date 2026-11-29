import 'package:flutter/material.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/ui/common/category_avatar.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class CategoryPicker extends StatelessWidget {
  const CategoryPicker({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<ExpenseCategory> categories;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s,
      children: [
        for (final c in categories)
          ChoiceChip(
            avatar: CategoryAvatar(
              iconKey: c.iconKey,
              paletteIndex: c.paletteIndex,
              radius: 10,
            ),
            label: Text(c.name),
            selected: c.id == selectedId,
            onSelected: (_) => onSelected(c.id),
          ),
      ],
    );
  }
}
