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
    this.color,
  });

  final int paisa;
  final MoneyTextSize size;
  final bool colorBySign;
  final bool showPaisa;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    var style = switch (size) {
      MoneyTextSize.hero => AppTextStyles.moneyHero(textTheme),
      MoneyTextSize.large => AppTextStyles.moneyLarge(textTheme),
      MoneyTextSize.regular => AppTextStyles.money(textTheme),
    };
    if (color != null) {
      style = style.copyWith(color: color);
    } else if (colorBySign && paisa != 0) {
      final colors = Theme.of(context).extension<KharchaColors>()!;
      style = style.copyWith(
        color: paisa > 0 ? colors.positive : colors.negative,
      );
    }
    final text = colorBySign
        ? MoneyFormatter.formatSigned(paisa, showPaisa: showPaisa)
        : MoneyFormatter.format(paisa, showPaisa: showPaisa);

    if (size != MoneyTextSize.regular) {
      final rsIdx = text.indexOf('Rs ');
      if (rsIdx != -1) {
        final prefix = text.substring(0, rsIdx + 3);
        final digits = text.substring(rsIdx + 3);
        final baseSize = style.fontSize ?? 24;
        final baseColor = style.color ?? DefaultTextStyle.of(context).style.color;
        return Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: prefix,
                style: style.copyWith(
                  fontSize: baseSize * 0.62,
                  fontWeight: FontWeight.w500,
                  color: baseColor?.withValues(alpha: 0.72),
                ),
              ),
              TextSpan(text: digits, style: style),
            ],
          ),
        );
      }
    }

    return Text(text, style: style);
  }
}
