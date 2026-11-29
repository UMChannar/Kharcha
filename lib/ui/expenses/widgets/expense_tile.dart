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
    final note = item.expense.note;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CategoryAvatar(
        iconKey: item.category.iconKey,
        paletteIndex: item.category.paletteIndex,
      ),
      title: Text(item.category.name),
      subtitle: note == null ? null : Text(note),
      trailing: MoneyText(paisa: item.expense.amountPaisa),
      onTap: onTap,
    );
  }
}
