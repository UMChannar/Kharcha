import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/domain/models/allocation_rule_input.dart';
import 'package:kharcha/domain/models/allocation_kind.dart';
import 'package:kharcha/domain/models/allocation_amount_type.dart';
import 'package:kharcha/data/repositories/allocation_rule_repository.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/data/db/app_database.dart';
import 'package:kharcha/data/repositories/savings_repository.dart';
import 'package:kharcha/domain/models/savings_entry_kind.dart';

Matcher appError(String text) => throwsA(
  isA<AppException>().having((e) => e.message, 'message', contains(text)),
);

void main() {
  late AppDatabase db;
  late SavingsRepository savings;
  late int potId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    savings = SavingsRepository(db);
    potId = (await savings.getActiveWithBalances()).single.account.id;
  });

  tearDown(() => db.close());

  Future<int> deposit(int paisa, DateTime date, {int? accountId}) =>
      savings.addEntry(
        accountId: accountId ?? potId,
        kind: SavingsEntryKind.deposit,
        amountPaisa: paisa,
        entryDate: date,
      );

  Future<int> withdraw(int paisa, DateTime date, {int? accountId}) =>
      savings.addEntry(
        accountId: accountId ?? potId,
        kind: SavingsEntryKind.withdrawal,
        amountPaisa: paisa,
        entryDate: date,
      );

  test('a fresh database has one default Savings pot', () async {
    final pots = await savings.getActiveWithBalances();
    expect(pots.length, 1);
    expect(pots.single.account.name, 'Savings');
    expect(pots.single.account.isDefault, isTrue);
    expect(pots.single.balancePaisa, 0);
  });

  test('balance carries over across months', () async {
    await deposit(1000000, DateTime(2026, 10, 5));
    await deposit(500000, DateTime(2026, 11, 3));
    await withdraw(300000, DateTime(2026, 11, 20));
    expect(await savings.getBalance(potId), 1200000);
    final watched = await savings.watchActiveWithBalances().first;
    expect(watched.single.balancePaisa, 1200000);
  });

  test('over-withdrawing is rejected and leaves the balance alone', () async {
    await deposit(10000, DateTime(2026, 11, 1));
    await expectLater(
      withdraw(10001, DateTime(2026, 11, 2)),
      appError('Not enough in this pot'),
    );
    expect(await savings.getBalance(potId), 10000);
  });

  test('deleting a deposit that would go negative is rejected', () async {
    final depositId = await deposit(10000, DateTime(2026, 11, 1));
    await withdraw(6000, DateTime(2026, 11, 2));
    await expectLater(
      savings.deleteEntry(depositId),
      appError('would make the pot balance negative'),
    );
    expect(await savings.getEntry(depositId), isNotNull);
  });

  Future<SavingsAccount> archivedPot(String name) async {
    await savings.createAccount(name);
    final pot = (await savings.getActiveWithBalances()).last.account;
    await deposit(100, DateTime(2026, 11, 1), accountId: pot.id);
    await withdraw(100, DateTime(2026, 11, 2), accountId: pot.id);
    await savings.removeAccount(pot.id);
    return pot;
  }

  test('the default pot cannot be removed', () async {
    await expectLater(
      savings.removeAccount(potId),
      appError("can't be removed"),
    );
  });

  test('a pot with money cannot be removed', () async {
    await savings.createAccount('Trip');
    final trip = (await savings.getActiveWithBalances()).last.account;
    await deposit(5000, DateTime(2026, 11, 1), accountId: trip.id);
    await expectLater(
      savings.removeAccount(trip.id),
      appError('Withdraw the balance'),
    );
  });

  test(
    'zero-balance pot with entries is archived, empty pot deleted',
    () async {
      await savings.createAccount('Trip');
      await savings.createAccount('Empty');
      final pots = await savings.getActiveWithBalances();
      final trip = pots.firstWhere((p) => p.account.name == 'Trip').account;
      final empty = pots.firstWhere((p) => p.account.name == 'Empty').account;
      await deposit(5000, DateTime(2026, 11, 1), accountId: trip.id);
      await withdraw(5000, DateTime(2026, 11, 2), accountId: trip.id);

      await savings.removeAccount(trip.id);
      await savings.removeAccount(empty.id);

      final all = await db.select(db.savingsAccounts).get();
      expect(all.firstWhere((a) => a.id == trip.id).archived, isTrue);
      expect(all.any((a) => a.id == empty.id), isFalse);
      expect((await savings.getActiveWithBalances()).length, 1);
    },
  );

  test(
    'accented duplicate names are rejected, archived names restore',
    () async {
      await savings.createAccount('Café');
      await expectLater(
        savings.createAccount('CAFÉ'),
        appError('already exists'),
      );
      final trip = await archivedPot('Trip');
      await savings.createAccount('trip');
      final restored = (await savings.getActiveWithBalances()).last.account;
      expect(restored.id, trip.id);
      expect(restored.name, 'trip');
    },
  );

  test('renaming to an archived pot name says archived', () async {
    await archivedPot('Old');
    await expectLater(
      savings.renameAccount(potId, 'old'),
      appError('archived'),
    );
  });

  test('entryDate round-trips as local midnight', () async {
    final id = await deposit(100, DateTime(2026, 11, 20));
    final entry = await savings.getEntry(id);
    expect(entry!.entryDate, DateTime(2026, 11, 20));
  });

  test('updateEntry refuses to move an entry to another pot', () async {
    await savings.createAccount('Trip');
    final other = (await savings.getActiveWithBalances())
        .firstWhere((p) => p.account.id != potId)
        .account
        .id;
    final id = await deposit(500, DateTime(2026, 11, 1));
    final entry = (await savings.getEntry(id))!;
    await expectLater(
      savings.updateEntry(entry.copyWith(accountId: other, amountPaisa: 900)),
      appError("can't be moved"),
    );
    final after = (await savings.getEntry(id))!;
    expect(after.accountId, potId);
    expect(after.amountPaisa, 500);
  });

  test('updateEntry on a missing entry throws', () async {
    final id = await deposit(500, DateTime(2026, 11, 1));
    final entry = (await savings.getEntry(id))!;
    await savings.deleteEntry(id);
    await expectLater(savings.updateEntry(entry), appError('no longer exists'));
  });

  test('updateEntry rolls back a kind change that goes negative', () async {
    final id = await deposit(500, DateTime(2026, 11, 1));
    await withdraw(200, DateTime(2026, 11, 2));
    final entry = (await savings.getEntry(id))!;
    await expectLater(
      savings.updateEntry(entry.copyWith(kind: SavingsEntryKind.withdrawal)),
      appError('negative'),
    );
    expect((await savings.getEntry(id))!.kind, SavingsEntryKind.deposit);
    expect(await savings.getBalance(potId), 300);
  });

  test('removing a pot used by a rule archives it', () async {
    await savings.createAccount('Trip');
    final trip = (await savings.getActiveWithBalances()).last.account;
    await AllocationRuleRepository(db).add(
      AllocationRuleInput(
        name: 'Trip fund',
        kind: AllocationKind.savings,
        amountType: AllocationAmountType.fixed,
        fixedAmountPaisa: 100,
        targetId: trip.id,
      ),
    );
    await savings.removeAccount(trip.id);
    final stored = (await db.select(db.savingsAccounts).get()).firstWhere(
      (a) => a.id == trip.id,
    );
    expect(stored.archived, isTrue);
  });
}
