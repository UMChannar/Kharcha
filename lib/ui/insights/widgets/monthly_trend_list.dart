import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/domain/models/month_total.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class MonthlyTrendList extends StatelessWidget {
  const MonthlyTrendList({super.key, required this.items});

  final List<MonthTotal> items;

  @override
  Widget build(BuildContext context) {
    final maxPaisa = items.fold(
      0,
      (m, e) => e.totalPaisa > m ? e.totalPaisa : m,
    );
    final color = Theme.of(context).colorScheme.primary;
    final reversed = items.reversed.toList();
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.l),
      itemCount: reversed.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.l),
      itemBuilder: (context, i) {
        final item = reversed[i];
        return LabeledProgressBar(
          label: DateFormat('MMM yyyy').format(item.month.start),
          paisa: item.totalPaisa,
          fraction: maxPaisa == 0 ? 0 : item.totalPaisa / maxPaisa,
          color: color,
        );
      },
    );
  }
}
