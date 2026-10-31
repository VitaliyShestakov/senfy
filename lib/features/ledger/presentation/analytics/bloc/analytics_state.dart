import 'dart:math' as math;

import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/reports.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class AnalyticsState implements AppFailureState {
  const AnalyticsState({
    required this.ledger,
    required this.period,
    this.yearly = false,
    required this.budgetMonth,
    this.premium = .free,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final DateTime period;
  final bool yearly;
  final DateTime budgetMonth;
  final PremiumStatus premium;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  bool get isPremium => premium == .active;

  bool get partial {
    final now = DateTime.now();
    return period.year == now.year && (yearly || period.month == now.month);
  }

  List<CategoryBudget> get budgets => List<CategoryBudget>.unmodifiable(
    ledger.budgets.where((budget) => budget.month == monthKey(budgetMonth)),
  );

  PeriodComparison? get comparison =>
      isPremium ? PeriodComparison(ledger, period, yearly) : null;

  List<PeriodSummary> get annual => isPremium
      ? List<PeriodSummary>.unmodifiable([
          for (var month = 1; month <= 12; month++)
            PeriodSummary(ledger.inPeriod(DateTime(period.year, month), false)),
        ])
      : const [];

  List<BudgetProgress> get budgetProgress => List<BudgetProgress>.unmodifiable(
    budgets.map((budget) => BudgetProgress(ledger, budget)),
  );

  Map<DateTime, List<BudgetProgress>> get savedBudgetGroups {
    final saved = List<CategoryBudget>.of(ledger.budgets)
      ..sort((first, second) => second.month.compareTo(first.month));
    final groups = <DateTime, List<BudgetProgress>>{};
    for (final budget in saved) {
      final month = DateTime.parse('${budget.month}-01');
      groups
          .putIfAbsent(month, () => <BudgetProgress>[])
          .add(BudgetProgress(ledger, budget));
    }
    return Map<DateTime, List<BudgetProgress>>.unmodifiable(
      <DateTime, List<BudgetProgress>>{
        for (final group in groups.entries)
          group.key: List<BudgetProgress>.unmodifiable(group.value),
      },
    );
  }

  double get annualChartMax => annual.fold<double>(
    1,
    (value, month) =>
        math.max(value, math.max(month.income, month.expense).toDouble()),
  );

  AnalyticsState copyWith({
    Ledger? ledger,
    DateTime? period,
    bool? yearly,
    DateTime? budgetMonth,
    PremiumStatus? premium,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    period: period ?? this.period,
    yearly: yearly ?? this.yearly,
    budgetMonth: budgetMonth ?? this.budgetMonth,
    premium: premium ?? this.premium,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
