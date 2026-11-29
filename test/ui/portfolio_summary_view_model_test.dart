import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/clock.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';
import 'package:kharcha/ui/investments/portfolio_summary_view_model.dart';
import 'package:kharcha/ui/investments/valuation_editor_view_model.dart';

class _FakeClock extends Clock {
  @override
  DateTime now() => DateTime(2026, 11, 30, 10);
}

void main() {
  late AppDatabase db;
  late InvestmentRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = InvestmentRepository(db);
  });
  tearDown(() => db.close());

  Future<void> pause() =>
      Future<void>.delayed(const Duration(milliseconds: 50));

  test('all holdings archived is not the empty state', () async {
    final id = await repo.addHolding(
      const HoldingInput(name: 'A', category: HoldingCategory.stock),
    );
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 5000,
      contributedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(id);
    final vm = PortfolioSummaryViewModel(
      investments: repo,
      clock: _FakeClock(),
    );
    await pause();
    expect(vm.hasHoldings, isTrue);
    expect(vm.hasActiveHoldings, isFalse);
    expect(vm.summary.rows, isNotEmpty);
    vm.dispose();
  });

  test('no holdings at all is the empty state', () async {
    final vm = PortfolioSummaryViewModel(
      investments: repo,
      clock: _FakeClock(),
    );
    await pause();
    expect(vm.hasHoldings, isFalse);
    vm.dispose();
  });

  test('valuation of exactly zero can be saved', () async {
    final vm = ValuationEditorViewModel(
      investments: repo,
      clock: _FakeClock(),
      initialMonth: const YearMonth(2026, 10),
    );
    await pause();
    vm.setAmount(0);
    expect(vm.canSave, isTrue);
    expect(await vm.save(), isTrue);
    expect(await repo.getValuation(const YearMonth(2026, 10)), 0);
    vm.setAmount(null);
    expect(vm.canSave, isFalse);
    vm.dispose();
  });
}
