import 'package:flutter/material.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/ui/categories/category_editor_dialog.dart';
import 'package:kharcha/ui/categories/category_list_view_model.dart';
import 'package:kharcha/ui/common/category_avatar.dart';
import 'package:kharcha/ui/common/confirm_dialog.dart';
import 'package:kharcha/ui/common/loading_view.dart';
import 'package:provider/provider.dart';

class CategoryListScreen extends StatelessWidget {
  const CategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          CategoryListViewModel(context.read<CategoryRepository>()),
      builder: (context, _) =>
          _build(context, context.watch<CategoryListViewModel>()),
    );
  }

  void _showError(BuildContext context, CategoryListViewModel vm) {
    final message = vm.errorMessage;
    if (message != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _add(BuildContext context, CategoryListViewModel vm) async {
    final result = await CategoryEditorDialog.show(context);
    if (result != null &&
        !await vm.add(result.name, result.iconKey, result.paletteIndex)) {
      if (context.mounted) {
        _showError(context, vm);
      }
    }
  }

  Future<void> _edit(
    BuildContext context,
    CategoryListViewModel vm,
    ExpenseCategory category,
  ) async {
    final result = await CategoryEditorDialog.show(context, existing: category);
    if (result != null &&
        !await vm.update(
          category.id,
          name: result.name,
          iconKey: result.iconKey,
          paletteIndex: result.paletteIndex,
        )) {
      if (context.mounted) {
        _showError(context, vm);
      }
    }
  }

  Future<void> _delete(
    BuildContext context,
    CategoryListViewModel vm,
    ExpenseCategory category,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Remove category?',
      message: 'Categories with expenses are archived and hidden, not deleted.',
      confirmLabel: 'Remove',
    );
    if (ok && !await vm.deleteOrArchive(category.id)) {
      if (context.mounted) {
        _showError(context, vm);
      }
    }
  }

  Widget _build(BuildContext context, CategoryListViewModel vm) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add category',
        onPressed: () => _add(context, vm),
        child: const Icon(Icons.add),
      ),
      body: vm.isLoading
          ? const LoadingView()
          : ListView(
              children: [
                for (final c in vm.categories)
                  ListTile(
                    leading: CategoryAvatar(
                      iconKey: c.iconKey,
                      paletteIndex: c.paletteIndex,
                    ),
                    title: Text(c.name),
                    onTap: () => _edit(context, vm, c),
                    trailing: IconButton(
                      tooltip: 'Remove',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _delete(context, vm, c),
                    ),
                  ),
              ],
            ),
    );
  }
}
