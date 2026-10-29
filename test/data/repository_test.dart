import 'dart:convert';
import 'dart:io';

import 'package:cashify/features/ledger/data/backup_codec.dart';
import 'package:cashify/features/ledger/data/database.dart';
import 'package:cashify/features/ledger/data/drift_ledger_repository.dart';
import 'package:cashify/features/ledger/domain/backup_repository.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // These tests deliberately open independent in-memory/file databases.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late CashifyDatabase database;
  late DriftLedgerRepository repository;
  var status = PremiumStatus.free;
  const expense = Transaction(
    id: 'e1',
    type: EntryType.expense,
    amount: 12345,
    categoryId: 'expense_cafe',
    date: '2026-10-28',
    note: 'Lunch',
  );
  const budget = CategoryBudget(
    categoryId: 'expense_cafe',
    month: '2026-10',
    amount: 20000,
  );
  setUp(() async {
    status = PremiumStatus.free;
    database = CashifyDatabase.forTesting(NativeDatabase.memory());
    repository = DriftLedgerRepository(
      database,
      PremiumAccessPolicy(() => status),
    );
    await repository.initialize();
  });
  tearDown(() => database.close());
  test(
    'reactive save, edit, delete and undo',
    () async {
      final values = <Ledger>[];
      final subscription = repository
          .watch(AppLanguage.english)
          .listen(values.add);
      await repository.saveEntry(expense);
      await repository
          .watch(AppLanguage.english)
          .firstWhere((l) => l.entries.length == 1);
      await repository.saveEntry(expense.withAmount(100));
      expect(
        (await repository.read()).entries.single.amount,
        100,
      );
      await repository.deleteEntry(expense.id);
      expect(
        (await repository.read()).entries,
        isEmpty,
      );
      await repository.saveEntry(expense);
      await repository
          .watch(AppLanguage.english)
          .firstWhere((l) => l.entries.singleOrNull?.amount == 12345);
      expect(
        values,
        isNotEmpty,
      );
      await subscription.cancel();
    },
  );
  test(
    'data survives database reopen',
    () async {
      final directory = await Directory.systemTemp.createTemp('cashify_test_');
      final file = File('${directory.path}/ledger.sqlite');
      final firstDb = CashifyDatabase.forTesting(NativeDatabase(file));
      final first = DriftLedgerRepository(
        firstDb,
        PremiumAccessPolicy(() => status),
      );
      await first.initialize(AppLanguage.russian);
      await first.saveEntry(expense);
      await firstDb.close();
      final secondDb = CashifyDatabase.forTesting(NativeDatabase(file));
      final second = DriftLedgerRepository(
        secondDb,
        PremiumAccessPolicy(() => status),
      );
      expect(
        (await second.read()).entries.single.note,
        'Lunch',
      );
      expect(
        (await second.read()).settings.currency,
        Currency.rub,
      );
      await secondDb.close();
      await directory.delete(recursive: true);
    },
  );
  test(
    'category limits apply across types and reactivation; expiry preserves records',
    () async {
      Category custom(int i) => Category(
        id: 'custom$i',
        type: i.isEven ? EntryType.income : EntryType.expense,
        name: 'Custom $i',
        icon: CategoryIcon.other,
        color: categoryColors.first,
      );
      for (var i = 0; i < 3; i++) {
        await repository.saveCategory(custom(i));
      }
      await expectLater(
        repository.saveCategory(custom(3)),
        throwsA(isA<PremiumRequired>()),
      );
      await repository.saveCategory(custom(0).copyWith(archived: true));
      await repository.saveCategory(custom(3));
      await expectLater(
        repository.saveCategory(custom(0)),
        throwsA(isA<PremiumRequired>()),
      );
      status = PremiumStatus.active;
      await repository.saveCategory(custom(0));
      status = PremiumStatus.expired;
      expect(
        (await repository.read()).categories
            .where((c) => !c.builtIn && !c.archived)
            .length,
        4,
      );
      await repository.saveEntry(
        const Transaction(
          id: 'custom_record',
          type: EntryType.income,
          amount: 100,
          categoryId: 'custom0',
          date: '2026-10-28',
        ),
      );
      await expectLater(
        repository.saveCategory(custom(4)),
        throwsA(isA<PremiumRequired>()),
      );
    },
  );
  test(
    'archiving preserves history and prevents new usage',
    () async {
      await repository.saveEntry(expense);
      final category = (await repository.read()).category('expense_cafe');
      await repository.saveCategory(category.copyWith(archived: true));
      await repository.saveEntry(expense.withAmount(300));
      await expectLater(
        repository.saveEntry(
          const Transaction(
            id: 'new',
            type: EntryType.expense,
            amount: 100,
            categoryId: 'expense_cafe',
            date: '2026-10-28',
          ),
        ),
        throwsFormatException,
      );
      expect(
        (await repository.read()).entries.single.amount,
        300,
      );
    },
  );
  test(
    'undo restores an archived-category record, but refuses a changed currency',
    () async {
      await repository.saveEntry(expense);
      await repository.saveCategory(
        (await repository.read())
            .category(expense.categoryId)
            .copyWith(archived: true),
      );
      await repository.deleteEntry(expense.id);
      await repository.undoDelete(
        expense,
        Currency.usd,
      );
      expect(
        (await repository.read()).entries.single.id,
        expense.id,
      );
      await repository.deleteEntry(expense.id);
      await repository.saveSettings(const AppSettings(currency: Currency.eur));
      await expectLater(
        repository.undoDelete(
          expense,
          Currency.usd,
        ),
        throwsFormatException,
      );
    },
  );
  test(
    'budgets are paid, monthly and preserved on expiry',
    () async {
      await expectLater(
        repository.saveBudget(budget),
        throwsA(isA<PremiumRequired>()),
      );
      status = PremiumStatus.active;
      await repository.saveBudget(budget);
      await repository.saveEntry(expense);
      await repository.copyBudgets(
        DateTime(
          2026,
          11,
        ),
      );
      expect(
        (await repository.read()).budgets.length,
        2,
      );
      await repository.saveBudget(
        const CategoryBudget(
          categoryId: 'expense_cafe',
          month: '2026-11',
          amount: 300,
        ),
      );
      await repository.copyBudgets(
        DateTime(
          2026,
          11,
        ),
      );
      expect(
        (await repository.read()).budgets.last.amount,
        300,
      );
      status = PremiumStatus.expired;
      await expectLater(
        repository.deleteBudget(budget),
        throwsA(isA<PremiumRequired>()),
      );
      await expectLater(
        repository.copyBudgets(
          DateTime(
            2026,
            12,
          ),
        ),
        throwsA(isA<PremiumRequired>()),
      );
      expect(
        (await repository.read()).budgets.length,
        2,
      );
      expect(
        (await repository.read()).spent(
          'expense_cafe',
          '2026-10',
        ),
        12345,
      );
    },
  );
  test(
    'comparison gating and empty previous periods',
    () async {
      await expectLater(
        repository.comparisonEntries(
          DateTime(
            2026,
            10,
          ),
          false,
        ),
        throwsA(isA<PremiumRequired>()),
      );
      status = PremiumStatus.active;
      expect(
        await repository.comparisonEntries(
          DateTime(
            2026,
            10,
          ),
          false,
        ),
        isEmpty,
      );
      await repository.saveEntry(expense);
      expect(
        (await repository.comparisonEntries(
          DateTime(
            2026,
            11,
          ),
          false,
        )).single.id,
        expense.id,
      );
    },
  );
  test(
    'imports a fixed pre-refactor v1 backup without changing its wire data',
    () async {
      final source = await File('test/fixtures/legacy_v1.json').readAsString();
      await repository.restoreBackup(source);
      final restored = await repository.read();
      expect(
        restored.entries.single.note,
        'Before refactor',
      );
      expect(
        restored.entries.single.amount,
        12345,
      );
      expect(
        restored.categories.length,
        15,
      );
      expect(
        restored.budgets.single.amount,
        20000,
      );
      expect(
        jsonDecode(await repository.exportBackup()),
        jsonDecode(source),
      );
    },
  );
  test(
    'backup round trip does not grant Premium',
    () async {
      status = PremiumStatus.active;
      await repository.saveEntry(expense);
      await repository.saveBudget(budget);
      final source = await repository.exportBackup();
      expect(
        source,
        isNot(contains('premium')),
      );
      await repository.deleteEntry(expense.id);
      status = PremiumStatus.free;
      await repository.restoreBackup(source);
      expect(
        (await repository.read()).entries.single.note,
        'Lunch',
      );
      expect(
        (await repository.read()).budgets.single.amount,
        20000,
      );
      await expectLater(
        repository.saveBudget(budget),
        throwsA(isA<PremiumRequired>()),
      );
    },
  );
  test(
    'invalid backups cannot change existing data',
    () async {
      await repository.saveEntry(expense);
      final before = await repository.exportBackup();
      final unsupported = jsonDecode(before) as Map<String, Object?>;
      unsupported['version'] = 999;
      final badReference = jsonDecode(before) as Map<String, Object?>;
      ((badReference['entries'] as List<Object?>).first
              as Map<String, Object?>)['categoryId'] =
          'missing';
      final badDate = jsonDecode(before) as Map<String, Object?>;
      ((badDate['entries'] as List<Object?>).first
              as Map<String, Object?>)['date'] =
          '2026-02-30';
      final duplicate = jsonDecode(before) as Map<String, Object?>;
      (duplicate['entries'] as List<Object?>).add(
        (duplicate['entries'] as List<Object?>).first,
      );
      for (final source in [
        'broken',
        jsonEncode(unsupported),
        jsonEncode(badReference),
        jsonEncode(badDate),
        jsonEncode(duplicate),
      ]) {
        await expectLater(
          repository.restoreBackup(source),
          throwsFormatException,
        );
        expect(
          await repository.exportBackup(),
          before,
        );
      }
    },
  );
  test(
    'cannot relabel the currency of existing records',
    () async {
      await repository.saveEntry(expense);
      await expectLater(
        repository.saveSettings(const AppSettings(currency: Currency.eur)),
        throwsFormatException,
      );
      expect(
        (await repository.read()).settings.currency,
        Currency.usd,
      );
    },
  );
  test(
    'conversion saves backup first and converts budgets with history',
    () async {
      status = PremiumStatus.active;
      await repository.saveEntry(expense);
      await repository.saveBudget(budget);
      final preview = await repository.previewConversion(
        Currency.kwd,
        '0.5',
      );
      var saved = false;
      expect(
        await repository.convertCurrency(
          preview,
          (source) async {
            expect(
              (await repository.read()).settings.currency,
              Currency.usd,
            );
            expect(
              BackupCodec.decode(source).entries.single.amount,
              12345,
            );
            saved = true;
            return true;
          },
        ),
        true,
      );
      expect(
        saved,
        true,
      );
      final after = await repository.read();
      expect(
        after.settings.currency,
        Currency.kwd,
      );
      expect(
        after.entries.single.amount,
        61725,
      );
      expect(
        after.budgets.single.amount,
        100000,
      );
      expect(
        after.entries.single.date,
        expense.date,
      );
    },
  );
  test(
    'cancelled or failed backup leaves database unchanged',
    () async {
      await repository.saveEntry(expense);
      final before = await repository.exportBackup();
      final preview = await repository.previewConversion(
        Currency.eur,
        '0.9',
      );
      expect(
        await repository.convertCurrency(
          preview,
          (_) async => false,
        ),
        false,
      );
      expect(
        await repository.exportBackup(),
        before,
      );
      await expectLater(
        repository.convertCurrency(
          preview,
          (_) async => throw const FileSystemException('failed'),
        ),
        throwsA(isA<FileSystemException>()),
      );
      expect(
        await repository.exportBackup(),
        before,
      );
    },
  );
  test(
    'stale preview cannot overwrite records added during backup',
    () async {
      await repository.saveEntry(expense);
      final preview = await repository.previewConversion(
        Currency.eur,
        '0.9',
      );
      await expectLater(
        repository.convertCurrency(
          preview,
          (_) async {
            await repository.saveEntry(expense.withAmount(500));
            return true;
          },
        ),
        throwsFormatException,
      );
      expect(
        (await repository.read()).entries.single.amount,
        500,
      );
      expect(
        (await repository.read()).settings.currency,
        Currency.usd,
      );
    },
  );
  test(
    'database insert failure rolls back conversion after deletes',
    () async {
      await repository.saveEntry(expense);
      final before = await repository.exportBackup();
      final preview = await repository.previewConversion(
        Currency.eur,
        '0.9',
      );
      await database.customStatement(
        "CREATE TRIGGER block_entries BEFORE INSERT ON entry_rows BEGIN SELECT RAISE(ABORT, 'test failure'); END",
      );
      await expectLater(
        repository.convertCurrency(
          preview,
          (_) async => true,
        ),
        throwsA(anything),
      );
      expect(
        await repository.exportBackup(),
        before,
      );
    },
  );
  test(
    'conversion rejects zero-rounded values and overflow',
    () async {
      await repository.saveEntry(expense.withAmount(1));
      await expectLater(
        repository.previewConversion(
          Currency.jpy,
          '0.000001',
        ),
        throwsFormatException,
      );
      await repository.saveEntry(expense.withAmount(maxMinor));
      await expectLater(
        repository.previewConversion(
          Currency.kwd,
          '999999999999',
        ),
        throwsFormatException,
      );
    },
  );
}

// Test-only ports preserve the previous scenarios while exercising the new use cases.
class CallbackBackups implements BackupRepository {
  CallbackBackups(this.onSave);

  final Future<bool> Function(String) onSave;

  @override
  Future<bool> save(Ledger ledger) => onSave(BackupCodec.encode(ledger));

  @override
  Future<Ledger?> pick() async => null;
}

extension TestBackupActions on DriftLedgerRepository {
  Future<String> exportBackup() async => BackupCodec.encode(await read());
  Future<bool> restoreBackup(String source) async =>
      RestoreBackup(
        this,
        CallbackBackups((_) async => false),
      )(
        BackupCodec.decode(source),
        saveCurrent: false,
      );
  Future<ConversionPreview> previewConversion(
    Currency currency,
    String rate,
  ) =>
      ConvertCurrency(
        this,
        CallbackBackups((_) async => false),
      ).preview(
        currency,
        rate,
      );
  Future<bool> convertCurrency(
    ConversionPreview preview,
    Future<bool> Function(String) save,
  ) => ConvertCurrency(
    this,
    CallbackBackups(save),
  )(preview);
}
