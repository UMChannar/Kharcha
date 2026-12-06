import 'package:flutter/material.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/hero_card.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/savings/savings_account_editor_dialog.dart';
import 'package:kharcha/ui/savings/savings_account_screen.dart';
import 'package:kharcha/ui/savings/savings_entry_editor_sheet.dart';
import 'package:kharcha/ui/savings/savings_list_view_model.dart';
import 'package:kharcha/ui/savings/widgets/savings_pot_card.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:provider/provider.dart';

class SavingsListScreen extends StatelessWidget {
  const SavingsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          SavingsListViewModel(savings: context.read<SavingsRepository>()),
      builder: (context, _) =>
          _build(context, context.watch<SavingsListViewModel>()),
    );
  }

  Future<void> _create(BuildContext context, SavingsListViewModel vm) async {
    final name = await SavingsAccountEditorDialog.show(context);
    if (name != null) {
      await vm.createPot(name);
    }
  }

  Widget _build(BuildContext context, SavingsListViewModel vm) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final onHero = colors.heroOnSurface;
    final potCountLabel = vm.pots.length == 1
        ? '1 active pot'
        : '${vm.pots.length} active pots';
    return Scaffold(
      body: SafeArea(
        child: vm.isLoading
            ? const LoadingView()
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.l,
                  AppSpacing.m,
                  AppSpacing.l,
                  AppSpacing.xl,
                ),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Savings Pots',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      FilledButton(
                        onPressed: () => _create(context, vm),
                        style: FilledButton.styleFrom(
                          backgroundColor: theme.colorScheme.primaryContainer,
                          foregroundColor: theme.colorScheme.primary,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.m,
                            vertical: AppSpacing.s,
                          ),
                          shape: const RoundedRectangleBorder(
                            borderRadius: AppRadii.large,
                          ),
                        ),
                        child: const Text('+ New pot'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                  if (vm.errorMessage != null) ...[
                    ErrorBanner(message: vm.errorMessage!),
                    const SizedBox(height: AppSpacing.m),
                  ],
                  HeroCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Liquid Savings',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: onHero.withValues(alpha: 0.78),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: MoneyText(
                            paisa: vm.totalPaisa,
                            size: MoneyTextSize.hero,
                            color: onHero,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.m,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: onHero.withValues(alpha: 0.16),
                            borderRadius: AppRadii.large,
                          ),
                          child: Text(
                            potCountLabel,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: onHero,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.l),
                  for (final pot in vm.pots)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.m),
                      child: SavingsPotCard(
                        pot: pot,
                        totalSavedPaisa: vm.totalPaisa,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                SavingsAccountScreen(accountId: pot.account.id),
                          ),
                        ),
                        onDeposit: () => SavingsEntryEditorSheet.show(
                          context,
                          accountId: pot.account.id,
                          kind: SavingsEntryKind.deposit,
                        ),
                        onWithdraw: () => SavingsEntryEditorSheet.show(
                          context,
                          accountId: pot.account.id,
                          kind: SavingsEntryKind.withdrawal,
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
