import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';

final class EntryDeletedEffect extends PresentationEffect {
  const EntryDeletedEffect(super.id, this.entry, this.currency);

  final Transaction entry;
  final Currency currency;
}
