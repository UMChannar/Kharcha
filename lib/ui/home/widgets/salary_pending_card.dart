import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/ui/common/app_card.dart';

class SalaryPendingCard extends StatelessWidget {
  const SalaryPendingCard({
    super.key,
    required this.month,
    required this.onReview,
  });

  final YearMonth month;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final label = DateFormat('MMMM yyyy').format(month.start);
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Salary for $label not recorded',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          FilledButton.tonal(onPressed: onReview, child: const Text('Review')),
        ],
      ),
    );
  }
}
