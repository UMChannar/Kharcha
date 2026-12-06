import 'package:flutter/material.dart';
import 'package:kharcha/ui/categories/category_list_screen.dart';
import 'package:kharcha/ui/common/app_card.dart';
import 'package:kharcha/ui/common/section_header.dart';
import 'package:kharcha/ui/import/import_screen.dart';
import 'package:kharcha/ui/salary/salary_history_screen.dart';
import 'package:kharcha/ui/settings/allocation_rule_list_screen.dart';
import 'package:kharcha/ui/settings/salary_settings_screen.dart';
import 'package:kharcha/ui/theme/app_radii.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/kharcha_colors.dart';
import 'package:kharcha/ui/theme/theme_mode_controller.dart';
import 'package:provider/provider.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeModeController>().mode;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & More')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.l,
          AppSpacing.s,
          AppSpacing.l,
          AppSpacing.xl,
        ),
        children: [
          const SectionHeader(title: 'Appearance'),
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.m),
            child: Row(
              children: [
                Expanded(
                  child: _themeButton(
                    context,
                    icon: Icons.light_mode_outlined,
                    label: 'Light',
                    selected: themeMode == ThemeMode.light,
                    onTap: () => context
                        .read<ThemeModeController>()
                        .setMode(ThemeMode.light),
                  ),
                ),
                const SizedBox(width: AppSpacing.s),
                Expanded(
                  child: _themeButton(
                    context,
                    icon: Icons.dark_mode_outlined,
                    label: 'Dark',
                    selected: themeMode == ThemeMode.dark,
                    onTap: () => context
                        .read<ThemeModeController>()
                        .setMode(ThemeMode.dark),
                  ),
                ),
                const SizedBox(width: AppSpacing.s),
                Expanded(
                  child: _themeButton(
                    context,
                    icon: Icons.brightness_auto_outlined,
                    label: 'System',
                    selected: themeMode == ThemeMode.system,
                    onTap: () => context
                        .read<ThemeModeController>()
                        .setMode(ThemeMode.system),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          const SectionHeader(title: 'Setup & automation'),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.m,
              vertical: AppSpacing.xs,
            ),
            child: Column(
              children: [
                _tile(
                  context,
                  icon: Icons.category_outlined,
                  title: 'Categories',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const CategoryListScreen(),
                    ),
                  ),
                ),
                const Divider(),
                _tile(
                  context,
                  icon: Icons.payments_outlined,
                  title: 'Salary settings',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SalarySettingsScreen(),
                    ),
                  ),
                ),
                const Divider(),
                _tile(
                  context,
                  icon: Icons.rule_outlined,
                  title: 'Allocation rules',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AllocationRuleListScreen(),
                    ),
                  ),
                ),
                const Divider(),
                _tile(
                  context,
                  icon: Icons.history,
                  title: 'Salary history',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SalaryHistoryScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          const SectionHeader(title: 'Data'),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.m,
              vertical: AppSpacing.xs,
            ),
            child: _tile(
              context,
              icon: Icons.upload_file_outlined,
              title: 'Import spreadsheet',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ImportScreen()),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _themeButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colors = theme.extension<KharchaColors>()!;
    final fg = selected
        ? theme.colorScheme.onPrimaryContainer
        : theme.colorScheme.onSurfaceVariant;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primaryContainer
              : colors.surfaceAlt,
          borderRadius: AppRadii.small,
          border: Border.all(
            color: selected ? theme.colorScheme.primary : Colors.transparent,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: fg),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: fg,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: AppRadii.small,
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 20,
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}
