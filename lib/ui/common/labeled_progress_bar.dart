import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class LabeledProgressBar extends StatelessWidget {
  const LabeledProgressBar({
    super.key,
    required this.label,
    required this.paisa,
    required this.fraction,
    required this.color,
  });

  final String label;
  final int paisa;
  final double fraction;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            MoneyText(paisa: paisa),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: AppRadii.small,
          child: LinearProgressIndicator(
            value: fraction.clamp(0.0, 1.0),
            color: color,
            backgroundColor: colors.surfaceAlt,
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}
