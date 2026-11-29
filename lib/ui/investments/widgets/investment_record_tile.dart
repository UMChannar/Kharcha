import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/domain/models/record_source.dart';
import 'package:kharcha/ui/common/money_text.dart';

class InvestmentRecordTile extends StatelessWidget {
  const InvestmentRecordTile({
    super.key,
    required this.date,
    required this.paisa,
    required this.note,
    required this.source,
    required this.onTap,
  });

  final DateTime date;
  final int paisa;
  final String? note;
  final RecordSource source;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final sourceLabel = switch (source) {
      RecordSource.manual => null,
      RecordSource.salary => 'Salary',
      RecordSource.import => 'Imported',
    };
    final subtitle = [?note, ?sourceLabel].join(' · ');
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Text(DateFormat('d MMM yyyy').format(date)),
      title: MoneyText(paisa: paisa),
      subtitle: subtitle.isEmpty ? null : Text(subtitle),
      onTap: onTap,
    );
  }
}
