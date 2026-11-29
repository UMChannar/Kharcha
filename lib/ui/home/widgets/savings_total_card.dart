import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';

class SavingsTotalCard extends StatelessWidget {
  const SavingsTotalCard({super.key, required this.totalPaisa});

  final int totalPaisa;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total saved', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.s),
          MoneyText(paisa: totalPaisa, size: MoneyTextSize.large),
        ],
      ),
    );
  }
}
