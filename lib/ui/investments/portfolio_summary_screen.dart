import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/investments/holding_detail_screen.dart';
import 'package:kharcha/ui/investments/holding_editor_dialog.dart';
import 'package:kharcha/ui/investments/investment_year_screen.dart';
import 'package:kharcha/ui/investments/portfolio_summary_view_model.dart';
import 'package:kharcha/ui/investments/widgets/holding_summary_tile.dart';
import 'package:kharcha/ui/investments/widgets/invest_add_actions_sheet.dart';
import 'package:kharcha/ui/investments/widgets/portfolio_summary_card.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:provider/provider.dart';

class PortfolioSummaryScreen extends StatelessWidget {
  const PortfolioSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PortfolioSummaryViewModel(
        investments: context.read<InvestmentRepository>(),
        clock: context.read<Clock>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<PortfolioSummaryViewModel>()),
    );
  }

  Future<void> _addHolding(
    BuildContext context,
    PortfolioSummaryViewModel vm,
  ) async {
    final input = await HoldingEditorDialog.show(context);
    if (input != null) {
      await vm.addHolding(input);
    }
  }

  Widget _build(BuildContext context, PortfolioSummaryViewModel vm) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    return Scaffold(
      body: SafeArea(
        child: vm.isLoading
            ? const LoadingView()
            : !vm.hasHoldings
            ? Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.l,
                      AppSpacing.m,
                      AppSpacing.l,
                      AppSpacing.s,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Investments',
                            style: theme.textTheme.titleLarge,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (vm.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.l),
                      child: ErrorBanner(message: vm.errorMessage!),
                    ),
                  Expanded(
                    child: EmptyState(
                      icon: Icons.trending_up,
                      message: 'Add your first holding',
                      actionLabel: 'Add holding',
                      onAction: () => _addHolding(context, vm),
                    ),
                  ),
                ],
              )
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
                          'Investments',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      if (vm.years.isNotEmpty)
                        OutlinedButton(
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => InvestmentYearScreen(
                                initialYear: vm.years.first,
                              ),
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: theme.colorScheme.surface,
                            side: BorderSide(color: colors.surfaceBorder),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.m,
                              vertical: AppSpacing.xs,
                            ),
                            shape: const RoundedRectangleBorder(
                              borderRadius: AppRadii.large,
                            ),
                          ),
                          child: Text('${vm.years.first}'),
                        ),
                      const SizedBox(width: AppSpacing.s),
                      FilledButton(
                        onPressed: () => _addHolding(context, vm),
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
                        child: const Text('+ Holding'),
                      ),
                      if (vm.hasActiveHoldings) ...[
                        const SizedBox(width: AppSpacing.s),
                        FilledButton(
                          onPressed: () => InvestAddActionsSheet.show(context),
                          style: FilledButton.styleFrom(
                            shape: const CircleBorder(),
                            padding: EdgeInsets.zero,
                            fixedSize: const Size(40, 40),
                          ),
                          child: const Icon(Icons.add, size: 20),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                  if (vm.errorMessage != null) ...[
                    ErrorBanner(message: vm.errorMessage!),
                    const SizedBox(height: AppSpacing.m),
                  ],
                  PortfolioSummaryCard(summary: vm.summary),
                  const SizedBox(height: AppSpacing.m),
                  if (vm.years.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: colors.surfaceAlt,
                        borderRadius: AppRadii.medium,
                      ),
                      child: Row(
                        children: [
                          for (final label in const [
                            'Performance',
                            'SIP',
                            'Dividends',
                          ])
                            Expanded(
                              child: GestureDetector(
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => InvestmentYearScreen(
                                      initialYear: vm.years.first,
                                    ),
                                  ),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: AppSpacing.s,
                                  ),
                                  decoration: BoxDecoration(
                                    color: label == 'Performance'
                                        ? theme.colorScheme.surface
                                        : Colors.transparent,
                                    borderRadius: AppRadii.small,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    label,
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: label == 'Performance'
                                              ? theme.colorScheme.onSurface
                                              : theme
                                                    .colorScheme
                                                    .onSurfaceVariant,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.l),
                  ],
                  const SectionHeader(title: 'Holdings'),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.l,
                      vertical: AppSpacing.xs,
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < vm.summary.rows.length; i++) ...[
                          HoldingSummaryTile(
                            row: vm.summary.rows[i],
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => HoldingDetailScreen(
                                  holdingId: vm.summary.rows[i].holding.id,
                                ),
                              ),
                            ),
                          ),
                          if (i < vm.summary.rows.length - 1) const Divider(),
                        ],
                      ],
                    ),
                  ),
                  if (vm.years.length > 1) ...[
                    const SizedBox(height: AppSpacing.l),
                    const SectionHeader(title: 'Yearly trackers'),
                    Wrap(
                      spacing: AppSpacing.s,
                      runSpacing: AppSpacing.s,
                      children: [
                        for (final year in vm.years)
                          ActionChip(
                            label: Text('$year'),
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    InvestmentYearScreen(initialYear: year),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
