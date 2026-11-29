import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/domain/models/day_total.dart';
import 'package:kharcha/ui/common/money_text.dart';

class DailyTotalsList extends StatelessWidget {
  const DailyTotalsList({super.key, required this.items});

  final List<DayTotal> items;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return ListTile(
          title: Text(DateFormat('EEE, d MMM').format(item.day)),
          subtitle: Text('${item.count} expense${item.count == 1 ? '' : 's'}'),
          trailing: MoneyText(paisa: item.totalPaisa),
        );
      },
    );
  }
}
