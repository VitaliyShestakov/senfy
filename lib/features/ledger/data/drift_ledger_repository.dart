import 'dart:convert';

import 'package:cashify/features/ledger/data/backup_codec.dart';
import 'package:cashify/features/ledger/data/category_seeds.dart';
import 'package:cashify/features/ledger/data/database.dart';
import 'package:cashify/features/ledger/data/dtos.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/ledger_rules.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:drift/drift.dart' show OrderingTerm, RowIdExtension;

class DriftLedgerRepository implements LedgerRepository {
  DriftLedgerRepository(this.database, this.access);

  static const _settingsRowId = 'settings';

  final CashifyDatabase database;
  final PremiumAccessPolicy access;

  @override
  Future<void> initialize([AppLanguage language = .english]) async {
    await database.transaction(() async {
      if (await database.select(database.settingRows).getSingleOrNull() !=
          null) {
        return;
      }
      await _replace(
        Ledger(
          categories: defaultCategories(),
          settings: AppSettings(
            language: language,
            currency: language == .russian ? .rub : .usd,
          ),
        ),
      );
    });
  }

  @override
  Stream<Ledger> watch(AppLanguage language) async* {
    await initialize(language);
    yield* database
        .customSelect(
          'SELECT COUNT(*) AS n FROM entry_rows',
          readsFrom: {
            database.entryRows,
            database.categoryRows,
            database.budgetRows,
            database.settingRows,
          },
        )
        .watch()
        .asyncMap((_) => read());
  }

  @override
  Future<Ledger> read() => database.transaction(() async {
    final categories = await database.select(database.categoryRows).get();
    // Keep insertion order explicit for the domain's newest-first display.
    final entries = await (database.select(
      database.entryRows,
    )..orderBy([(table) => OrderingTerm.asc(table.rowId)])).get();
    final budgets = await database.select(database.budgetRows).get();
    final settings = await database.select(database.settingRows).getSingle();
    return Ledger(
      categories: categories
          .map(
            (c) => CategoryDto.decode(
              jsonDecode(c.payload) as Map<String, Object?>,
            ),
          )
          .toList(),
      entries: entries
          .map(
            (e) => TransactionDto.decode(
              jsonDecode(e.payload) as Map<String, Object?>,
            ),
          )
          .toList(),
      budgets: budgets
          .map(
            (b) => CategoryBudgetDto.decode(
              jsonDecode(b.payload) as Map<String, Object?>,
            ),
          )
          .toList(),
      settings: AppSettingsDto.decode(
        jsonDecode(settings.payload) as Map<String, Object?>,
      ),
    );
  });

  Future<void> _replace(Ledger ledger) async {
    ledger.validate();
    await database.delete(database.entryRows).go();
    await database.delete(database.budgetRows).go();
    await database.delete(database.categoryRows).go();
    await database.delete(database.settingRows).go();
    await database.batch((batch) {
      batch.insertAll(
        database.categoryRows,
        ledger.categories.map(
          (c) => CategoryRowsCompanion.insert(
            id: c.id,
            payload: jsonEncode(CategoryDto.encode(c)),
          ),
        ),
      );
      batch.insertAll(
        database.entryRows,
        ledger.entries.map(
          (e) => EntryRowsCompanion.insert(
            id: e.id,
            payload: jsonEncode(TransactionDto.encode(e)),
          ),
        ),
      );
      batch.insertAll(
        database.budgetRows,
        ledger.budgets.map(
          (b) => BudgetRowsCompanion.insert(
            id: '${b.month}:${b.categoryId}',
            payload: jsonEncode(CategoryBudgetDto.encode(b)),
          ),
        ),
      );
      batch.insert(
        database.settingRows,
        SettingRowsCompanion.insert(
          id: _settingsRowId,
          payload: jsonEncode(AppSettingsDto.encode(ledger.settings)),
        ),
      );
    });
  }

  @override
  Future<void> saveEntry(Transaction entry) => database.transaction(() async {
    final ledger = await read();
    LedgerRules.entryChange(ledger, entry);
    await database
        .into(database.entryRows)
        .insertOnConflictUpdate(
          EntryRowsCompanion.insert(
            id: entry.id,
            payload: jsonEncode(TransactionDto.encode(entry)),
          ),
        );
  });

  @override
  Future<void> undoDelete(Transaction entry, Currency originalCurrency) =>
      database.transaction(() async {
        final ledger = await read();
        LedgerRules.undoDelete(ledger, entry, originalCurrency);
        await database
            .into(database.entryRows)
            .insert(
              EntryRowsCompanion.insert(
                id: entry.id,
                payload: jsonEncode(TransactionDto.encode(entry)),
              ),
            );
      });

  @override
  Future<void> deleteEntry(String id) =>
      (database.delete(database.entryRows)..where((t) => t.id.equals(id))).go();

  @override
  Future<void> saveSettings(AppSettings settings) =>
      database.transaction(() async {
        final current = await read();
        LedgerRules.settingsChange(current, settings);
        await database
            .into(database.settingRows)
            .insertOnConflictUpdate(
              SettingRowsCompanion.insert(
                id: _settingsRowId,
                payload: jsonEncode(AppSettingsDto.encode(settings)),
              ),
            );
      });

  @override
  Future<void> saveCategory(Category category) =>
      database.transaction(() async {
        final ledger = await read();
        access.allowCategory(ledger, category);
        LedgerRules.categoryChange(ledger, category);
        await database
            .into(database.categoryRows)
            .insertOnConflictUpdate(
              CategoryRowsCompanion.insert(
                id: category.id,
                payload: jsonEncode(CategoryDto.encode(category)),
              ),
            );
      });

  @override
  Future<void> saveBudget(CategoryBudget budget, {CategoryBudget? original}) =>
      database.transaction(() async {
        access.require(.budgets);
        final ledger = await read();
        LedgerRules.budgetChange(ledger, budget, original: original);
        await database
            .into(database.budgetRows)
            .insertOnConflictUpdate(
              BudgetRowsCompanion.insert(
                id: '${budget.month}:${budget.categoryId}',
                payload: jsonEncode(CategoryBudgetDto.encode(budget)),
              ),
            );
        if (original != null && original.month != budget.month) {
          await (database.delete(database.budgetRows)..where(
                (row) =>
                    row.id.equals('${original.month}:${original.categoryId}'),
              ))
              .go();
        }
      });

  @override
  Future<void> deleteBudget(CategoryBudget budget) async {
    access.require(.budgets);
    await (database.delete(
      database.budgetRows,
    )..where((t) => t.id.equals('${budget.month}:${budget.categoryId}'))).go();
  }

  @override
  Future<void> copyBudgets(DateTime month) => database.transaction(() async {
    access.require(.budgets);
    final ledger = await read();
    for (final budget in LedgerRules.previousMonthBudgets(ledger, month)) {
      await saveBudget(budget);
    }
  });

  @override
  Future<List<Transaction>> comparisonEntries(
    DateTime period,
    bool yearly,
  ) async {
    access.require(.comparisons);
    final ledger = await read();
    return ledger.inPeriod(
      yearly
          ? DateTime(period.year - 1)
          : DateTime(period.year, period.month - 1),
      yearly,
    );
  }

  @override
  Future<void> replace(Ledger ledger, {Ledger? expected}) =>
      database.transaction(() async {
        if (expected != null &&
            BackupCodec.encode(await read()) != BackupCodec.encode(expected)) {
          throw const DomainFailure(.staleConversion);
        }
        await _replace(ledger);
      });
}
