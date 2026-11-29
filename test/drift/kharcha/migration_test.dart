// dart format width=80
// ignore_for_file: unused_local_variable, unused_import
import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/date_only.dart';

import 'generated/schema.dart';

import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('simple database migrations', () {
    // These simple tests verify all possible schema updates with a simple (no
    // data) migration. This is a quick way to ensure that written database
    // migrations properly alter the schema.
    const versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      group('from $fromVersion', () {
        for (final toVersion in versions.skip(i + 1)) {
          test('to $toVersion', () async {
            final schema = await verifier.schemaAt(fromVersion);
            final db = AppDatabase(schema.newConnection());
            await verifier.migrateAndValidate(db, toVersion);
            await db.close();
          });
        }
      });
    }
  });

  test('migration from v1 to v2 does not corrupt data', () async {
    final spentOn = DateOnly.toStorage(DateTime(2026, 11, 20));
    final oldExpenseCategoriesData = <v1.ExpenseCategoriesData>[
      const v1.ExpenseCategoriesData(
        id: 1,
        name: 'Food',
        iconKey: 'food',
        paletteIndex: 0,
        sortOrder: 0,
        archived: 0,
      ),
    ];
    final expectedNewExpenseCategoriesData = <v2.ExpenseCategoriesData>[
      const v2.ExpenseCategoriesData(
        id: 1,
        name: 'Food',
        iconKey: 'food',
        paletteIndex: 0,
        sortOrder: 0,
        archived: 0,
      ),
    ];

    final oldExpensesData = <v1.ExpensesData>[
      v1.ExpensesData(
        id: 1,
        amountPaisa: 25000,
        categoryId: 1,
        spentOn: spentOn,
        createdAt: 1700000000,
      ),
    ];
    final expectedNewExpensesData = <v2.ExpensesData>[
      v2.ExpensesData(
        id: 1,
        amountPaisa: 25000,
        categoryId: 1,
        spentOn: spentOn,
        createdAt: 1700000000,
      ),
    ];

    await verifier.testWithDataIntegrity(
      oldVersion: 1,
      newVersion: 2,
      createOld: v1.DatabaseAtV1.new,
      createNew: v2.DatabaseAtV2.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.expenseCategories, oldExpenseCategoriesData);
        batch.insertAll(oldDb.expenses, oldExpensesData);
      },
      validateItems: (newDb) async {
        expect(
          await newDb.select(newDb.expenseCategories).get(),
          expectedNewExpenseCategoriesData,
        );
        expect(
          await newDb.select(newDb.expenses).get(),
          expectedNewExpensesData,
        );
        final pots = await newDb.select(newDb.savingsAccounts).get();
        expect(pots.length, 1);
        expect(pots.single.name, 'Savings');
        expect(pots.single.isDefault, 1);
        expect(await newDb.select(newDb.savingsEntries).get(), isEmpty);
        expect(await newDb.select(newDb.holdings).get(), isEmpty);
        expect(
          await newDb.select(newDb.investmentContributions).get(),
          isEmpty,
        );
        expect(await newDb.select(newDb.dividends).get(), isEmpty);
        expect(await newDb.select(newDb.portfolioValuations).get(), isEmpty);
      },
    );
  });

  test('migration from v2 to v3 does not corrupt data', () async {
    final day = DateOnly.toStorage(DateTime(2026, 11, 20));
    const category = v2.ExpenseCategoriesData(
      id: 1,
      name: 'Food',
      iconKey: 'food',
      paletteIndex: 0,
      sortOrder: 0,
      archived: 0,
    );
    final expense = v2.ExpensesData(
      id: 1,
      amountPaisa: 25000,
      categoryId: 1,
      spentOn: day,
      createdAt: 1700000000,
    );
    const account = v2.SavingsAccountsData(
      id: 1,
      name: 'Savings',
      isDefault: 1,
      archived: 0,
      sortOrder: 0,
      createdAt: 1700000000,
    );
    final entry = v2.SavingsEntriesData(
      id: 1,
      accountId: 1,
      kind: 'deposit',
      amountPaisa: 1500000,
      entryDate: day,
      createdAt: 1700000000,
    );
    const holding = v2.HoldingsData(
      id: 1,
      name: 'Index fund',
      category: 'mutualFund',
      sortOrder: 0,
      archived: 0,
    );
    final contribution = v2.InvestmentContributionsData(
      id: 1,
      holdingId: 1,
      amountPaisa: 850000,
      contributedOn: day,
      source: 'manual',
      createdAt: 1700000000,
    );
    const valuation = v2.PortfolioValuationsData(
      id: 1,
      year: 2026,
      month: 10,
      valuePaisa: 99900000,
    );

    await verifier.testWithDataIntegrity(
      oldVersion: 2,
      newVersion: 3,
      createOld: v2.DatabaseAtV2.new,
      createNew: v3.DatabaseAtV3.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.expenseCategories, [category]);
        batch.insertAll(oldDb.expenses, [expense]);
        batch.insertAll(oldDb.savingsAccounts, [account]);
        batch.insertAll(oldDb.savingsEntries, [entry]);
        batch.insertAll(oldDb.holdings, [holding]);
        batch.insertAll(oldDb.investmentContributions, [contribution]);
        batch.insertAll(oldDb.portfolioValuations, [valuation]);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.expenseCategories).get(), [
          const v3.ExpenseCategoriesData(
            id: 1,
            name: 'Food',
            iconKey: 'food',
            paletteIndex: 0,
            sortOrder: 0,
            archived: 0,
          ),
        ]);
        expect(await newDb.select(newDb.expenses).get(), [
          v3.ExpensesData(
            id: 1,
            amountPaisa: 25000,
            categoryId: 1,
            spentOn: day,
            createdAt: 1700000000,
          ),
        ]);
        expect(await newDb.select(newDb.savingsAccounts).get(), [
          const v3.SavingsAccountsData(
            id: 1,
            name: 'Savings',
            isDefault: 1,
            archived: 0,
            sortOrder: 0,
            createdAt: 1700000000,
          ),
        ]);
        expect(await newDb.select(newDb.savingsEntries).get(), [
          v3.SavingsEntriesData(
            id: 1,
            accountId: 1,
            kind: 'deposit',
            amountPaisa: 1500000,
            entryDate: day,
            createdAt: 1700000000,
          ),
        ]);
        expect(await newDb.select(newDb.holdings).get(), [
          const v3.HoldingsData(
            id: 1,
            name: 'Index fund',
            category: 'mutualFund',
            sortOrder: 0,
            archived: 0,
          ),
        ]);
        expect(await newDb.select(newDb.investmentContributions).get(), [
          v3.InvestmentContributionsData(
            id: 1,
            holdingId: 1,
            amountPaisa: 850000,
            contributedOn: day,
            source: 'manual',
            createdAt: 1700000000,
          ),
        ]);
        expect(await newDb.select(newDb.portfolioValuations).get(), [
          const v3.PortfolioValuationsData(
            id: 1,
            year: 2026,
            month: 10,
            valuePaisa: 99900000,
          ),
        ]);
        final settings = await newDb.select(newDb.appSettings).get();
        expect(settings, [const v3.AppSettingsData(id: 1, salaryDay: 1)]);
        expect(await newDb.select(newDb.salaryRuns).get(), isEmpty);
        expect(await newDb.select(newDb.allocationRules).get(), isEmpty);
      },
    );
  });
}
