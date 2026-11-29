import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/year_month.dart';

class MonthSwitcher extends StatelessWidget {
  const MonthSwitcher({
    super.key,
    required this.value,
    required this.onChanged,
    this.max,
    this.min,
  });

  final YearMonth value;
  final ValueChanged<YearMonth> onChanged;
  final YearMonth? max;
  final YearMonth? min;

  @override
  Widget build(BuildContext context) {
    final canGoNext = max == null || value.compareTo(max!) < 0;
    final canGoPrevious = min == null || value.compareTo(min!) > 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: 'Previous month',
          icon: const Icon(Icons.chevron_left),
          onPressed: canGoPrevious ? () => onChanged(value.previous()) : null,
        ),
        Text(
          DateFormat('MMMM yyyy').format(value.start),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        IconButton(
          tooltip: 'Next month',
          icon: const Icon(Icons.chevron_right),
          onPressed: canGoNext ? () => onChanged(value.next()) : null,
        ),
      ],
    );
  }
}
