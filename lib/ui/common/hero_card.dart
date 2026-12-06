import 'package:flutter/material.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';

/// Signature Emerald Ledger gradient hero card for top-level financial summaries.
class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<KharchaColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadii.large,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.heroStart, colors.heroEnd],
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: AppRadii.large,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadii.large,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: DefaultTextStyle.merge(
              style: TextStyle(color: colors.heroOnSurface),
              child: IconTheme.merge(
                data: IconThemeData(color: colors.heroOnSurface),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
