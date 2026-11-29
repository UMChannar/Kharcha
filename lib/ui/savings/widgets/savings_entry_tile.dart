import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/ui/common/money_text.dart';

class SavingsEntryTile extends StatelessWidget {
  const SavingsEntryTile({super.key, required this.entry, required this.onTap});

  final SavingsEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDeposit = entry.kind == SavingsEntryKind.deposit;
    final note = entry.note;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Text(DateFormat('d MMM').format(entry.entryDate)),
      title: Text(note ?? (isDeposit ? 'Deposit' : 'Withdrawal')),
      trailing: MoneyText(
        paisa: isDeposit ? entry.amountPaisa : -entry.amountPaisa,
        colorBySign: true,
      ),
      onTap: onTap,
    );
  }
}
