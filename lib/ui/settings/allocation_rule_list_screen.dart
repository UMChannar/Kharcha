import 'package:flutter/material.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/ui/common/empty_state.dart';
import 'package:kharcha/ui/common/error_banner.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/settings/allocation_rule_editor_screen.dart';
import 'package:kharcha/ui/settings/allocation_rule_list_view_model.dart';
import 'package:kharcha/ui/settings/widgets/allocation_rule_tile.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:provider/provider.dart';

class AllocationRuleListScreen extends StatelessWidget {
  const AllocationRuleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AllocationRuleListViewModel(
        rules: context.read<AllocationRuleRepository>(),
      ),
      builder: (context, _) =>
          _build(context, context.watch<AllocationRuleListViewModel>()),
    );
  }

  void _openEditor(BuildContext context, {int? ruleId}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AllocationRuleEditorScreen(ruleId: ruleId),
      ),
    );
  }

  Widget _build(BuildContext context, AllocationRuleListViewModel vm) {
    return Scaffold(
      appBar: AppBar(title: const Text('Allocation rules')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(context),
        icon: const Icon(Icons.add),
        label: const Text('Add rule'),
      ),
      body: vm.isLoading
          ? const LoadingView()
          : vm.isEmpty
          ? const EmptyState(
              icon: Icons.rule_outlined,
              message:
                  'No rules yet. Rules split your salary into bills, '
                  'savings and investments on salary day.',
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.s),
              children: [
                if (vm.errorMessage != null) ...[
                  ErrorBanner(message: vm.errorMessage!),
                  const SizedBox(height: AppSpacing.m),
                ],
                for (final kind in AllocationKind.values)
                  if (vm.rulesFor(kind).isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.l,
                      ),
                      child: SectionHeader(title: kind.label),
                    ),
                    for (final rule in vm.rulesFor(kind))
                      AllocationRuleTile(
                        rule: rule,
                        targetLabel: vm.labelFor(rule),
                        onTap: () => _openEditor(context, ruleId: rule.id),
                        onActiveChanged: (v) => vm.setActive(rule, v),
                      ),
                  ],
              ],
            ),
    );
  }
}
