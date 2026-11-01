import 'package:cashify/shared/presentation/effects/presentation_effect.dart';

final class BudgetSavedEffect extends PresentationEffect {
  const BudgetSavedEffect(super.id, this.month);

  final DateTime month;
}
