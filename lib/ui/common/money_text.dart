import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/theme/app_text_styles.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

class MoneyText extends StatelessWidget {
  const MoneyText({
    super.key,
    required this.paisa,
    this.size = MoneyTextSize.regular,
    this.colorBySign = false,
    this.showPaisa = false,
  });

  final int paisa;
  final MoneyTextSize size;
  final bool colorBySign;
  final bool showPaisa;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    var style = size == MoneyTextSize.large
        ? AppTextStyles.moneyLarge(textTheme)
        : AppTextStyles.money(textTheme);
    if (colorBySign && paisa != 0) {
      final colors = Theme.of(context).extension<KharchaColors>()!;
      style = style.copyWith(
        color: paisa > 0 ? colors.positive : colors.negative,
      );
    }
    final text = colorBySign
        ? MoneyFormatter.formatSigned(paisa, showPaisa: showPaisa)
        : MoneyFormatter.format(paisa, showPaisa: showPaisa);
    return Text(text, style: style);
  }
}
