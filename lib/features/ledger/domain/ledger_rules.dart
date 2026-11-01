import 'package:cashify/features/ledger/domain/ledger.dart';

/// Aggregate invariants evaluated inside the storage transaction to avoid races.
abstract final class LedgerRules {
  static void entryChange(Ledger ledger, Transaction entry) {
    Ledger(
      categories: ledger.categories,
      entries: [entry],
      settings: ledger.settings,
    ).validate();
    final existing = ledger.entries.where((e) => e.id == entry.id).firstOrNull;
    if (ledger.category(entry.categoryId).archived &&
        existing?.categoryId != entry.categoryId) {
      throw const DomainFailure(.category);
    }
  }

  static void undoDelete(
    Ledger ledger,
    Transaction entry,
    Currency originalCurrency,
  ) {
    if (ledger.settings.currency != originalCurrency ||
        ledger.entries.any((e) => e.id == entry.id)) {
      throw const DomainFailure(.undo);
    }
    Ledger(
      categories: ledger.categories,
      entries: [...ledger.entries, entry],
      settings: ledger.settings,
    ).validate();
  }

  static void settingsChange(Ledger ledger, AppSettings settings) {
    if (settings.currency != ledger.settings.currency &&
        (ledger.entries.isNotEmpty || ledger.budgets.isNotEmpty)) {
      throw const DomainFailure(.conversionRequired);
    }
    Ledger(categories: ledger.categories, settings: settings).validate();
  }

  static void categoryChange(Ledger ledger, Category category) {
    Ledger(
      categories: [
        ...ledger.categories.where((c) => c.id != category.id),
        category,
      ],
      entries: ledger.entries,
      budgets: ledger.budgets,
      settings: ledger.settings,
    ).validate();
  }

  static void budgetChange(
    Ledger ledger,
    CategoryBudget budget, {
    CategoryBudget? original,
  }) {
    if (original != null) {
      final previous = ledger.budgets
          .where(
            (item) =>
                item.month == original.month &&
                item.categoryId == original.categoryId,
          )
          .firstOrNull;
      if (previous == null ||
          previous.amount != original.amount ||
          budget.categoryId != original.categoryId) {
        throw const DomainFailure(.budgetChanged);
      }
      if (budget.month != original.month &&
          ledger.budgets.any(
            (item) =>
                item.month == budget.month &&
                item.categoryId == budget.categoryId,
          )) {
        throw const DomainFailure(.budgetExists);
      }
    }
    if (ledger.category(budget.categoryId).archived) {
      throw const DomainFailure(.category);
    }
    Ledger(
      categories: ledger.categories,
      budgets: [budget],
      settings: ledger.settings,
    ).validate();
  }

  static List<CategoryBudget> previousMonthBudgets(
    Ledger ledger,
    DateTime month,
  ) {
    final previous = monthKey(DateTime(month.year, month.month - 1));
    final target = monthKey(month);
    return [
      for (final budget in ledger.budgets.where(
        (b) => b.month == previous && !ledger.category(b.categoryId).archived,
      ))
        if (!ledger.budgets.any(
          (b) => b.month == target && b.categoryId == budget.categoryId,
        ))
          CategoryBudget(
            categoryId: budget.categoryId,
            month: target,
            amount: budget.amount,
          ),
    ];
  }
}
