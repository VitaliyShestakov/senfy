import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';

final class BudgetEditorRequestedEffect extends PresentationEffect {
  const BudgetEditorRequestedEffect(super.id, this.month, this.budget);

  final DateTime month;
  final CategoryBudget? budget;
}
