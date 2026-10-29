import 'ledger.dart';

abstract interface class LedgerRepository {
  Future<void> initialize([AppLanguage language = .english]);

  Stream<Ledger> watch(AppLanguage language);

  Future<Ledger> read();

  Future<void> saveEntry(Transaction entry);

  Future<void> undoDelete(
    Transaction entry,
    Currency originalCurrency,
  );

  Future<void> deleteEntry(String id);

  Future<void> saveSettings(AppSettings settings);

  Future<void> saveCategory(Category category);

  Future<void> saveBudget(CategoryBudget budget);

  Future<void> deleteBudget(CategoryBudget budget);

  Future<void> copyBudgets(DateTime month);

  Future<List<Transaction>> comparisonEntries(
    DateTime period,
    bool yearly,
  );

  Future<void> replace(
    Ledger ledger, {
    Ledger? expected,
  });
}
