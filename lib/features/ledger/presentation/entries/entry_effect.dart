import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

final class EntryDeletedEffect extends PresentationEffect {
  const EntryDeletedEffect(super.id, this.entry, this.currency);

  final Transaction entry;
  final Currency currency;
}
