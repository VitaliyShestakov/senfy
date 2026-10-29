import 'ledger.dart';

class SpendingShare {
  const SpendingShare(
    this.categoryId,
    this.amount,
    this.percentage,
  );

  final String categoryId;
  final int amount;
  final double percentage;
}

class PeriodSummary {
  PeriodSummary(Iterable<Transaction> entries) {
    final byCategory = <String, int>{};
    var incomeValue = 0;
    var expenseValue = 0;
    for (final entry in entries) {
      if (entry.type == .income) {
        incomeValue += entry.amount;
      } else {
        expenseValue += entry.amount;
        byCategory.update(
          entry.categoryId,
          (value) => value + entry.amount,
          ifAbsent: () => entry.amount,
        );
      }
    }
    income = incomeValue;
    expense = expenseValue;
    final sorted = byCategory.entries.toList()
      ..sort(
        (a, b) => b.value.compareTo(a.value),
      );
    categories = List<SpendingShare>.unmodifiable(
      sorted.map(
        (e) => SpendingShare(
          e.key,
          e.value,
          expenseValue == 0 ? 0 : e.value / expenseValue * 100,
        ),
      ),
    );
  }

  late final int income;
  late final int expense;
  late final List<SpendingShare> categories;

  int get remaining => income - expense;
}

class MetricChange {
  const MetricChange(
    this.current,
    this.previous,
  );

  final int current;
  final int previous;

  int get delta => current - previous;

  double? get percentage => previous == 0 ? null : delta / previous * 100;
}

class PeriodComparison {
  PeriodComparison(
    Ledger ledger,
    DateTime period,
    bool yearly,
  ) {
    previousPeriod = yearly
        ? DateTime(period.year - 1)
        : DateTime(
            period.year,
            period.month - 1,
          );
    final current = PeriodSummary(
      ledger.inPeriod(
        period,
        yearly,
      ),
    );
    final previous = PeriodSummary(
      ledger.inPeriod(
        previousPeriod,
        yearly,
      ),
    );
    income = MetricChange(
      current.income,
      previous.income,
    );
    expense = MetricChange(
      current.expense,
      previous.expense,
    );
    final currentTotals = {
      for (final c in current.categories) c.categoryId: c.amount,
    };
    final previousTotals = {
      for (final c in previous.categories) c.categoryId: c.amount,
    };
    categories = {
      for (final id in {...currentTotals.keys, ...previousTotals.keys})
        id: MetricChange(
          currentTotals[id] ?? 0,
          previousTotals[id] ?? 0,
        ),
    };
  }

  late final DateTime previousPeriod;
  late final MetricChange income;
  late final MetricChange expense;
  late final Map<String, MetricChange> categories;
}

enum BudgetLevel { normal, warning, exhausted }

class BudgetProgress {
  BudgetProgress(
    Ledger ledger,
    this.budget,
  ) : spent = ledger.spent(
        budget.categoryId,
        budget.month,
      );

  final CategoryBudget budget;
  final int spent;

  double get ratio => spent / budget.amount;

  int get percentage => (ratio * 100).round();

  int get remaining => budget.amount - spent;

  BudgetLevel get level => ratio >= 1
      ? .exhausted
      : ratio >= .8
      ? .warning
      : .normal;
}
