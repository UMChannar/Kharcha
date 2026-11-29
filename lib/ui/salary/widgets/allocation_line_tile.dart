import 'package:flutter/material.dart';
import 'package:kharcha/core/money/basis_points.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/domain/models/salary_draft_line.dart';
import 'package:kharcha/ui/common/amount_input_field.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class AllocationLineTile extends StatefulWidget {
  const AllocationLineTile({
    super.key,
    required this.line,
    required this.onIncludedChanged,
    required this.onAmountChanged,
  });

  final SalaryDraftLine line;
  final ValueChanged<bool> onIncludedChanged;
  final ValueChanged<int?> onAmountChanged;

  @override
  State<AllocationLineTile> createState() => _AllocationLineTileState();
}

class _AllocationLineTileState extends State<AllocationLineTile> {
  late final TextEditingController _controller = TextEditingController(
    text: MoneyFormatter.formatPlain(widget.line.amountPaisa),
  );

  @override
  void didUpdateWidget(AllocationLineTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final line = widget.line;
    if (!line.manuallyEdited &&
        line.amountPaisa != oldWidget.line.amountPaisa) {
      _controller.text = MoneyFormatter.formatPlain(line.amountPaisa);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final line = widget.line;
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final percent = line.percentBasisPoints;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s),
      child: Row(
        children: [
          Checkbox(
            value: line.included,
            onChanged: (value) => widget.onIncludedChanged(value ?? false),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(line.name, style: theme.textTheme.titleSmall),
                    ),
                    if (percent != null) ...[
                      const SizedBox(width: AppSpacing.s),
                      Text(
                        BasisPoints.format(percent),
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ],
                ),
                Text(
                  line.targetLabel ?? 'Removed — edit the rule',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: line.targetAvailable ? null : colors.negative,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s),
          SizedBox(
            width: 140,
            child: AmountInputField(
              controller: _controller,
              label: 'Amount',
              onChanged: widget.onAmountChanged,
            ),
          ),
        ],
      ),
    );
  }
}
