import 'package:flutter/material.dart';
import 'package:kharcha/data/import/xlsx_file_picker.dart';
import 'package:kharcha/data/repositories/import_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/import_plan.dart';
import 'package:kharcha/domain/models/import_result.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/primary_button.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/import/import_stage.dart';
import 'package:kharcha/ui/import/import_view_model.dart';
import 'package:kharcha/ui/import/widgets/import_holding_tile.dart';
import 'package:kharcha/ui/import/widgets/import_summary_card.dart';
import 'package:kharcha/ui/import/widgets/import_warnings_card.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class ImportScreen extends StatelessWidget {
  const ImportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ImportViewModel(
        picker: context.read<XlsxFilePicker>(),
        imports: context.read<ImportRepository>(),
        investments: context.read<InvestmentRepository>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<ImportViewModel>()),
    );
  }

  Future<void> _confirm(BuildContext context, ImportViewModel vm) async {
    final previous = vm.plan?.previousImportCount ?? 0;
    if (previous > 0) {
      final ok = await showConfirmDialog(
        context,
        title: 'Replace earlier import?',
        message:
            '$previous records from your last import will be replaced. '
            'Records you added yourself or on salary day are kept.',
        confirmLabel: 'Replace',
      );
      if (!ok) {
        return;
      }
    }
    await vm.confirmImport();
  }

  Widget _build(BuildContext context, ImportViewModel vm) {
    return Scaffold(
      appBar: AppBar(title: const Text('Import spreadsheet')),
      body: switch (vm.stage) {
        ImportStage.reading || ImportStage.importing => const LoadingView(),
        ImportStage.idle => _idle(context, vm),
        ImportStage.preview => _preview(context, vm),
        ImportStage.done => _done(context, vm.result!),
      },
    );
  }

  Widget _idle(BuildContext context, ImportViewModel vm) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        Text(
          'Choose your Investment Portfolio .xlsx. Only numbers you typed in '
          'are imported; totals and formulas are recalculated by the app.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.l),
        if (vm.errorMessage != null) ...[
          ErrorBanner(message: vm.errorMessage!),
          const SizedBox(height: AppSpacing.l),
        ],
        PrimaryButton(
          label: 'Choose file',
          isBusy: vm.isBusy,
          onPressed: vm.pickAndRead,
        ),
      ],
    );
  }

  Widget _preview(BuildContext context, ImportViewModel vm) {
    final ImportPlan plan = vm.plan!;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        if (vm.errorMessage != null) ...[
          ErrorBanner(message: vm.errorMessage!),
          const SizedBox(height: AppSpacing.l),
        ],
        ImportSummaryCard(plan: plan, sheetsRead: vm.sheetsRead),
        const SizedBox(height: AppSpacing.m),
        const SectionHeader(title: 'Holdings'),
        for (final holding in plan.holdings)
          ImportHoldingTile(
            plan: holding,
            existing: vm.existing.holdings,
            onTargetChanged: (id) => vm.setTarget(holding.parsed.name, id),
          ),
        if (plan.warnings.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.m),
          ImportWarningsCard(warnings: plan.warnings),
        ],
        const SizedBox(height: AppSpacing.l),
        PrimaryButton(
          label: 'Import',
          isBusy: vm.isBusy,
          onPressed: () => _confirm(context, vm),
        ),
        TextButton(
          onPressed: vm.reset,
          child: const Text('Choose a different file'),
        ),
      ],
    );
  }

  Widget _done(BuildContext context, ImportResult result) {
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Import complete', style: textTheme.titleMedium),
              const SizedBox(height: AppSpacing.s),
              Text(
                '${result.holdingsCreated} holdings created, '
                '${result.holdingsRestored} restored',
                style: textTheme.bodyMedium,
              ),
              Text(
                '${result.contributions} contributions, '
                '${result.dividends} dividends',
                style: textTheme.bodyMedium,
              ),
              Text(
                '${result.valuations} month-end values',
                style: textTheme.bodyMedium,
              ),
              if (result.previousRecordsReplaced > 0)
                Text(
                  '${result.previousRecordsReplaced} earlier imported '
                  'records replaced',
                  style: textTheme.bodyMedium,
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        PrimaryButton(
          label: 'Done',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
