import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class DayGroupHeader extends StatelessWidget {
  const DayGroupHeader({
    super.key,
    required this.day,
    required this.today,
    required this.totalPaisa,
  });

  final DateTime day;
  final DateTime today;
  final int totalPaisa;

  String get _label {
    final diff = DateTime(
      today.year,
      today.month,
      today.day,
    ).difference(DateTime(day.year, day.month, day.day)).inDays;
    if (diff == 0) {
      return 'Today';
    }
    if (diff == 1) {
      return 'Yesterday';
    }
    return DateFormat('EEE, d MMM').format(day);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.l, bottom: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(_label, style: Theme.of(context).textTheme.titleSmall),
          ),
          MoneyText(paisa: totalPaisa),
        ],
      ),
    );
  }
}
