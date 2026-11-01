import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

final class BudgetEditorRequestedEffect extends PresentationEffect {
  const BudgetEditorRequestedEffect(super.id, this.month, this.budget);

  final DateTime month;
  final CategoryBudget? budget;
}
