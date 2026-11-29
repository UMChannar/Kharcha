import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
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
import 'package:kharcha/ui/theme/app_spacing.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invest'),
        actions: [
          IconButton(
            tooltip: 'Add holding',
            icon: const Icon(Icons.library_add_outlined),
            onPressed: () => _addHolding(context, vm),
          ),
        ],
      ),
      floatingActionButton: vm.hasActiveHoldings
          ? FloatingActionButton.extended(
              onPressed: () => InvestAddActionsSheet.show(context),
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            )
          : null,
      body: vm.isLoading
          ? const LoadingView()
          : !vm.hasHoldings
          ? Column(
              children: [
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
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                if (vm.errorMessage != null) ...[
                  ErrorBanner(message: vm.errorMessage!),
                  const SizedBox(height: AppSpacing.l),
                ],
                PortfolioSummaryCard(summary: vm.summary),
                const SectionHeader(title: 'Holdings'),
                for (final row in vm.summary.rows)
                  HoldingSummaryTile(
                    row: row,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            HoldingDetailScreen(holdingId: row.holding.id),
                      ),
                    ),
                  ),
                const SectionHeader(title: 'Yearly trackers'),
                Wrap(
                  spacing: AppSpacing.s,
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
                const SizedBox(height: AppSpacing.xxl * 2),
              ],
            ),
    );
  }
}
