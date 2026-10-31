import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class BudgetEvent {
  const BudgetEvent();
}

final class BudgetAmountChanged extends BudgetEvent {
  const BudgetAmountChanged(this.amount);

  final String amount;
}

final class BudgetCategorySelected extends BudgetEvent {
  const BudgetCategorySelected(this.categoryId);

  final String? categoryId;
}

final class BudgetLedgerUpdated extends BudgetEvent {
  const BudgetLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class BudgetSaveRequested extends BudgetEvent {
  const BudgetSaveRequested();
}

final class BudgetDeleteRequested extends BudgetEvent {
  const BudgetDeleteRequested();
}

final class BudgetEffectHandled extends BudgetEvent {
  const BudgetEffectHandled(this.id);

  final int id;
}
