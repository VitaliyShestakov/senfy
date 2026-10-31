import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';

sealed class AnalyticsEvent {
  const AnalyticsEvent();
}

final class AnalyticsLedgerUpdated extends AnalyticsEvent {
  const AnalyticsLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class AnalyticsPeriodSelected extends AnalyticsEvent {
  const AnalyticsPeriodSelected(this.period);

  final DateTime period;
}

final class AnalyticsPeriodModeSelected extends AnalyticsEvent {
  const AnalyticsPeriodModeSelected(this.yearly);

  final bool yearly;
}

final class AnalyticsPremiumChanged extends AnalyticsEvent {
  const AnalyticsPremiumChanged(this.premium);

  final PremiumStatus premium;
}

final class BudgetMonthSelected extends AnalyticsEvent {
  const BudgetMonthSelected(this.month);

  final DateTime month;
}

final class BudgetEditorRequested extends AnalyticsEvent {
  const BudgetEditorRequested(this.budget);

  final CategoryBudget? budget;
}

final class PreviousBudgetsCopyRequested extends AnalyticsEvent {
  const PreviousBudgetsCopyRequested();
}

final class AnalyticsEffectHandled extends AnalyticsEvent {
  const AnalyticsEffectHandled(this.id);

  final int id;
}

final class ComparisonAccessRequested extends AnalyticsEvent {
  const ComparisonAccessRequested();
}
