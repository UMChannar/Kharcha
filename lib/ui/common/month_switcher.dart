import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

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
    final theme = Theme.of(context);
    final border =
        theme.extension<KharchaColors>()?.surfaceBorder ??
        theme.colorScheme.outlineVariant;
    final canGoNext = max == null || value.compareTo(max!) < 0;
    final canGoPrevious = min == null || value.compareTo(min!) > 0;
    return Center(
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: AppRadii.large,
          border: Border.all(color: border),
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Previous month',
              icon: const Icon(Icons.chevron_left, size: 18),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              onPressed:
                  canGoPrevious ? () => onChanged(value.previous()) : null,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
              child: Text(
                DateFormat('MMM yyyy').format(value.start),
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Next month',
              icon: const Icon(Icons.chevron_right, size: 18),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              onPressed: canGoNext ? () => onChanged(value.next()) : null,
            ),
          ],
        ),
      ),
    );
  }
}
