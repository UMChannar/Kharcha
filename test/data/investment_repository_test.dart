import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/investment_repository.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/holding_input.dart';

Matcher appError(String text) => throwsA(
  isA<AppException>().having((e) => e.message, 'message', contains(text)),
);

void main() {
  late AppDatabase db;
  late InvestmentRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = InvestmentRepository(db);
  });

  tearDown(() => db.close());

  Future<int> holding(String name) => repo.addHolding(
    HoldingInput(name: name, category: HoldingCategory.stock),
  );

  test('holding names are case-insensitive', () async {
    await holding('Café Fund');
    await expectLater(holding('CAFÉ FUND'), appError('already exists'));
  });

  test('removeHolding archives with records, deletes without', () async {
    final used = await holding('Used');
    final unused = await holding('Unused');
    await repo.addContribution(
      holdingId: used,
      amountPaisa: 100,
      contributedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(used);
    await repo.removeHolding(unused);
    expect((await repo.getHolding(used))!.archived, isTrue);
    expect(await repo.getHolding(unused), isNull);
  });

  test('re-adding an archived holding restores it', () async {
    final id = await holding('Used');
    await repo.addDividend(
      holdingId: id,
      amountPaisa: 100,
      receivedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(id);
    final again = await repo.addHolding(
      const HoldingInput(name: 'USED', category: HoldingCategory.etf),
    );
    expect(again, id);
    final restored = (await repo.getHolding(id))!;
    expect(restored.archived, isFalse);
    expect(restored.name, 'USED');
    expect(restored.category, HoldingCategory.etf);
  });

  test('adding a record to an archived holding throws', () async {
    final id = await holding('Used');
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 100,
      contributedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(id);
    await expectLater(
      repo.addContribution(
        holdingId: id,
        amountPaisa: 100,
        contributedOn: DateTime(2026, 6, 2),
      ),
      appError('Choose a holding'),
    );
  });

  test('setValuation inserts, updates in place and clears', () async {
    const month = YearMonth(2026, 10);
    await repo.setValuation(month, 100);
    await repo.setValuation(month, 250);
    expect(await repo.getValuation(month), 250);
    expect((await db.select(db.portfolioValuations).get()).length, 1);
    await repo.setValuation(month, null);
    expect(await repo.getValuation(month), isNull);
  });

  test('getPortfolioData returns everything', () async {
    final id = await holding('A');
    await repo.addContribution(
      holdingId: id,
      amountPaisa: 100,
      contributedOn: DateTime(2026, 6, 1),
    );
    await repo.addDividend(
      holdingId: id,
      amountPaisa: 5,
      receivedOn: DateTime(2026, 7, 1),
    );
    await repo.setValuation(const YearMonth(2026, 6), 120);
    final data = await repo.getPortfolioData();
    expect(data.holdings.length, 1);
    expect(data.contributions.length, 1);
    expect(data.dividends.length, 1);
    expect(data.valuations.length, 1);
  });

  test('watchPortfolioData emits again after a change', () async {
    final emissions = repo.watchPortfolioData().take(2).toList();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await holding('A');
    final list = await emissions.timeout(const Duration(seconds: 5));
    expect(list.first.holdings, isEmpty);
    expect(list.last.holdings.length, 1);
  });

  test('updateContribution validates a changed holding', () async {
    final a = await holding('A');
    final b = await holding('B');
    final gone = await holding('Gone');
    await repo.addContribution(
      holdingId: gone,
      amountPaisa: 1,
      contributedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(gone);
    final id = await repo.addContribution(
      holdingId: a,
      amountPaisa: 100,
      contributedOn: DateTime(2026, 6, 1),
    );
    final item = (await repo.getContribution(id))!;
    await expectLater(
      repo.updateContribution(item.copyWith(holdingId: gone)),
      appError('Choose a holding'),
    );
    await expectLater(
      repo.updateContribution(item.copyWith(holdingId: 9999)),
      appError('Choose a holding'),
    );
    await repo.updateContribution(item.copyWith(holdingId: b));
    expect((await repo.getContribution(id))!.holdingId, b);
    await repo.deleteContribution(id);
    await expectLater(
      repo.updateContribution(item),
      appError('no longer exists'),
    );
  });

  test('records on an archived holding can still be edited in place', () async {
    final a = await holding('A');
    final id = await repo.addDividend(
      holdingId: a,
      amountPaisa: 100,
      receivedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(a);
    final item = (await repo.getDividend(id))!;
    await repo.updateDividend(item.copyWith(amountPaisa: 250));
    expect((await repo.getDividend(id))!.amountPaisa, 250);
  });

  test('updateDividend validates a changed holding', () async {
    final a = await holding('A');
    final b = await holding('B');
    await repo.addContribution(
      holdingId: b,
      amountPaisa: 1,
      contributedOn: DateTime(2026, 6, 1),
    );
    await repo.removeHolding(b);
    final id = await repo.addDividend(
      holdingId: a,
      amountPaisa: 100,
      receivedOn: DateTime(2026, 6, 1),
    );
    final item = (await repo.getDividend(id))!;
    await expectLater(
      repo.updateDividend(item.copyWith(holdingId: b)),
      appError('Choose a holding'),
    );
    await repo.deleteDividend(id);
    await expectLater(repo.updateDividend(item), appError('no longer exists'));
  });

  test('removing a holding used by a rule archives it', () async {
    final id = await holding('Ruled');
    await AllocationRuleRepository(db).add(
      AllocationRuleInput(
        name: 'SIP',
        kind: AllocationKind.investment,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100,
        targetId: id,
      ),
    );
    await repo.removeHolding(id);
    expect((await repo.getHolding(id))!.archived, isTrue);
  });
}
