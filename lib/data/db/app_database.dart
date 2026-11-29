import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:kharcha/data/db/app_database.steps.dart';
import 'package:kharcha/data/db/date_only_converter.dart';
import 'package:kharcha/data/db/default_categories.dart';
import 'package:kharcha/data/db/tables/allocation_rules_table.dart';
import 'package:kharcha/data/db/tables/app_settings_table.dart';
import 'package:kharcha/data/db/tables/expense_categories_table.dart';
import 'package:kharcha/data/db/tables/dividends_table.dart';
import 'package:kharcha/data/db/tables/expenses_table.dart';
import 'package:kharcha/data/db/tables/holdings_table.dart';
import 'package:kharcha/data/db/tables/investment_contributions_table.dart';
import 'package:kharcha/data/db/tables/portfolio_valuations_table.dart';
import 'package:kharcha/data/db/tables/salary_runs_table.dart';
import 'package:kharcha/data/db/tables/savings_accounts_table.dart';
import 'package:kharcha/data/db/tables/savings_entries_table.dart';

import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/record_source.dart';
import 'package:kharcha/domain/models/salary_run_status.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ExpenseCategories,
    Expenses,
    SavingsAccounts,
    SavingsEntries,
    Holdings,
    InvestmentContributions,
    Dividends,
    PortfolioValuations,
    SalaryRuns,
    AllocationRules,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.open() => AppDatabase(driftDatabase(name: 'kharcha'));

  /// Raw SQL on purpose, so the upgrade step keeps working after later
  /// column additions.
  Future<void> _insertDefaultSavingsPot() => customStatement(
    "INSERT INTO savings_accounts (name, is_default, archived, sort_order) "
    "VALUES ('Savings', 1, 0, 0)",
  );

  /// Raw SQL on purpose, like the default pot above.
  Future<void> _insertSettingsRow() => customStatement(
    'INSERT OR IGNORE INTO app_settings (id, salary_day) VALUES (1, 1)',
  );

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await batch((b) {
        b.insertAll(expenseCategories, [
          for (var i = 0; i < defaultCategories.length; i++)
            ExpenseCategoriesCompanion.insert(
              name: defaultCategories[i].name,
              iconKey: defaultCategories[i].iconKey,
              paletteIndex: defaultCategories[i].paletteIndex,
              sortOrder: i,
            ),
        ]);
      });
      await _insertDefaultSavingsPot();
      await _insertSettingsRow();
    },
    onUpgrade: stepByStep(
      from1To2: (m, schema) async {
        await m.createTable(schema.savingsAccounts);
        await m.createTable(schema.savingsEntries);
        await m.createTable(schema.holdings);
        await m.createTable(schema.investmentContributions);
        await m.createTable(schema.dividends);
        await m.createTable(schema.portfolioValuations);
        await _insertDefaultSavingsPot();
      },
      from2To3: (m, schema) async {
        await m.createTable(schema.salaryRuns);
        await m.createTable(schema.allocationRules);
        await m.createTable(schema.appSettings);
        await m.addColumn(schema.expenses, schema.expenses.salaryRunId);
        await m.addColumn(
          schema.savingsEntries,
          schema.savingsEntries.salaryRunId,
        );
        await m.addColumn(
          schema.investmentContributions,
          schema.investmentContributions.salaryRunId,
        );
        await _insertSettingsRow();
      },
    ),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
