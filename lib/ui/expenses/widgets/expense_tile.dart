import 'package:flutter/material.dart';
import 'package:kharcha/domain/models/expense_with_category.dart';
import 'package:kharcha/ui/common/category_avatar.dart';
import 'package:kharcha/ui/common/money_text.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({super.key, required this.item, required this.onTap});

  final ExpenseWithCategory item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final note = item.expense.note;
    final hasNote = note != null && note.trim().isNotEmpty;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CategoryAvatar(
        iconKey: item.category.iconKey,
        paletteIndex: item.category.paletteIndex,
      ),
      title: Text(
        hasNote ? note : item.category.name,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: hasNote
          ? Text(
              item.category.name,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailing: MoneyText(paisa: item.expense.amountPaisa),
      onTap: onTap,
    );
  }
}
