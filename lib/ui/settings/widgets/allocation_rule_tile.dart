import 'package:flutter/material.dart';
import 'package:kharcha/core/money/basis_points.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class AllocationRuleTile extends StatelessWidget {
  const AllocationRuleTile({
    super.key,
    required this.rule,
    required this.targetLabel,
    required this.onTap,
    required this.onActiveChanged,
  });

  final AllocationRule rule;
  final String? targetLabel;
  final VoidCallback onTap;
  final ValueChanged<bool> onActiveChanged;

  String get _amountText => rule.amountType == AllocationAmountType.fixed
      ? MoneyFormatter.format(rule.fixedAmountPaisa ?? 0)
      : '${BasisPoints.format(rule.percentBasisPoints ?? 0)} of salary';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    return ListTile(
      title: Text(rule.name),
      subtitle: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: targetLabel ?? 'Target removed',
              style: targetLabel == null
                  ? theme.textTheme.bodyMedium?.copyWith(color: colors.negative)
                  : null,
            ),
            TextSpan(text: ' · $_amountText'),
          ],
        ),
      ),
      trailing: Switch(value: rule.active, onChanged: onActiveChanged),
      onTap: onTap,
    );
  }
}
