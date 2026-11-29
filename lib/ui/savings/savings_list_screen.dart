import 'package:flutter/material.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/money_text.dart';
import 'package:kharcha/ui/common/money_text_size.dart';
import 'package:kharcha/ui/savings/savings_account_editor_dialog.dart';
import 'package:kharcha/ui/savings/savings_account_screen.dart';
import 'package:kharcha/ui/savings/savings_list_view_model.dart';
import 'package:kharcha/ui/savings/widgets/savings_pot_card.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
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
    return Scaffold(
      appBar: AppBar(title: const Text('Savings')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _create(context, vm),
        icon: const Icon(Icons.add),
        label: const Text('New pot'),
      ),
      body: vm.isLoading
          ? const LoadingView()
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.l),
              children: [
                if (vm.errorMessage != null) ...[
                  ErrorBanner(message: vm.errorMessage!),
                  const SizedBox(height: AppSpacing.l),
                ],
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total saved',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      MoneyText(
                        paisa: vm.totalPaisa,
                        size: MoneyTextSize.large,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.m),
                for (final pot in vm.pots)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.m),
                    child: SavingsPotCard(
                      pot: pot,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              SavingsAccountScreen(accountId: pot.account.id),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
