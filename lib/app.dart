import 'package:flutter/material.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/import/xlsx_file_picker.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/data/repositories/category_repository.dart';
import 'package:kharcha/data/repositories/expense_repository.dart';
import 'package:kharcha/data/repositories/import_repository.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/data/repositories/salary_repository.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/data/repositories/settings_repository.dart';
import 'package:kharcha/ui/salary/salary_prompt_gate.dart';
import 'package:kharcha/ui/shell/home_shell.dart';
import 'package:kharcha/ui/theme/app_theme.dart';
import 'package:kharcha/ui/theme/theme_mode_controller.dart';
import 'package:provider/provider.dart';

class KharchaApp extends StatelessWidget {
  const KharchaApp({super.key, required this.database, required this.clock});

  final AppDatabase database;
  final Clock clock;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AppDatabase>.value(value: database),
        Provider<Clock>.value(value: clock),
        Provider<CategoryRepository>(
          create: (_) => CategoryRepository(database),
        ),
        Provider<ExpenseRepository>(create: (_) => ExpenseRepository(database)),
        Provider<SavingsRepository>(create: (_) => SavingsRepository(database)),
        Provider<InvestmentRepository>(
          create: (_) => InvestmentRepository(database),
        ),
        Provider<ImportRepository>(create: (_) => ImportRepository(database)),
        Provider<XlsxFilePicker>(create: (_) => const XlsxFilePicker()),
        Provider<SettingsRepository>(
          create: (_) => SettingsRepository(database, clock: clock),
        ),
        Provider<AllocationRuleRepository>(
          create: (_) => AllocationRuleRepository(database),
        ),
        Provider<SalaryRepository>(
          create: (c) => SalaryRepository(
            c.read<AppDatabase>(),
            expenses: c.read<ExpenseRepository>(),
            savings: c.read<SavingsRepository>(),
            investments: c.read<InvestmentRepository>(),
            settings: c.read<SettingsRepository>(),
          ),
        ),
        Provider<RouteObserver<ModalRoute<Object?>>>(
          create: (_) => RouteObserver<ModalRoute<Object?>>(),
        ),
        ChangeNotifierProvider<ThemeModeController>(
          create: (_) => ThemeModeController()..load(),
        ),
      ],
      child: Builder(
        builder: (context) => MaterialApp(
          title: 'Kharcha',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: context.watch<ThemeModeController>().mode,
          navigatorObservers: [
            context.read<RouteObserver<ModalRoute<Object?>>>(),
          ],
          home: const SalaryPromptGate(child: HomeShell()),
        ),
      ),
    );
  }
}
