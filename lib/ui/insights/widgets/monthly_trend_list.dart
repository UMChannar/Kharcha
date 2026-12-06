import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/domain/models/month_total.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/labeled_progress_bar.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class MonthlyTrendList extends StatelessWidget {
  const MonthlyTrendList({super.key, required this.items});

  final List<MonthTotal> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final primary = theme.colorScheme.primary;
    final maxPaisa = items.fold(
      0,
      (m, e) => e.totalPaisa > m ? e.totalPaisa : m,
    );
    final lastSix = items.length > 6 ? items.sublist(items.length - 6) : items;
    final reversed = items.reversed.toList();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        if (lastSix.isNotEmpty) ...[
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '6-Month Spending Trend',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.l),
                SizedBox(
                  height: 112,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < lastSix.length; i++) ...[
                        if (i > 0) const SizedBox(width: AppSpacing.s),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: FractionallySizedBox(
                                    heightFactor: maxPaisa == 0
                                        ? 0.08
                                        : (lastSix[i].totalPaisa / maxPaisa)
                                              .clamp(0.08, 1.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: i == lastSix.length - 1
                                            ? primary
                                            : colors.surfaceAlt,
                                        borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(AppRadii.s),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                DateFormat('MMM').format(lastSix[i].month.start),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: i == lastSix.length - 1
                                      ? theme.colorScheme.onSurface
                                      : theme.colorScheme.onSurfaceVariant,
                                  fontWeight: i == lastSix.length - 1
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.m),
        ],
        AppCard(
          child: Column(
            children: [
              for (var i = 0; i < reversed.length; i++) ...[
                LabeledProgressBar(
                  label: DateFormat('MMM yyyy').format(reversed[i].month.start),
                  paisa: reversed[i].totalPaisa,
                  fraction: maxPaisa == 0
                      ? 0
                      : reversed[i].totalPaisa / maxPaisa,
                  color: primary,
                ),
                if (i < reversed.length - 1)
                  const SizedBox(height: AppSpacing.l),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
