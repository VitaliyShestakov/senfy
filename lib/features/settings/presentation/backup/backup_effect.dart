import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';

final class RestoreConfirmationEffect extends PresentationEffect {
  const RestoreConfirmationEffect(super.id, this.candidate);

  final Ledger candidate;
}
