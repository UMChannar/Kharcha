import 'package:flutter/material.dart';
import 'package:kharcha/ui/common/keep_alive_tab.dart';
import 'package:kharcha/ui/expenses/expense_editor_sheet.dart';
import 'package:kharcha/ui/expenses/expense_list_view.dart';
import 'package:kharcha/ui/insights/insights_view.dart';

class SpendingScreen extends StatelessWidget {
  const SpendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Spending'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Log'),
              Tab(text: 'Insights'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: 'Add expense',
          onPressed: () => ExpenseEditorSheet.show(context),
          child: const Icon(Icons.add),
        ),
        body: const TabBarView(
          children: [
            KeepAliveTab(child: ExpenseListView()),
            KeepAliveTab(child: InsightsView()),
          ],
        ),
      ),
    );
  }
}
