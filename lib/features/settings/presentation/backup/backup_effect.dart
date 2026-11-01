import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

final class RestoreConfirmationEffect extends PresentationEffect {
  const RestoreConfirmationEffect(super.id, this.candidate);

  final Ledger candidate;
}
