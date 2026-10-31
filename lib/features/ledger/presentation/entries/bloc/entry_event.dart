import 'package:cashify/core/amount_input.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class EntryEvent {
  const EntryEvent();
}

final class EntryAmountChanged extends EntryEvent {
  const EntryAmountChanged(this.amount);

  final String amount;
}

final class EntryAmountKeyPressed extends EntryEvent {
  const EntryAmountKeyPressed(this.key);

  final AmountInputKey key;
}

final class EntryAmountCleared extends EntryEvent {
  const EntryAmountCleared();
}

final class EntryNoteChanged extends EntryEvent {
  const EntryNoteChanged(this.note);

  final String note;
}

final class EntryTypeSelected extends EntryEvent {
  const EntryTypeSelected(this.type);

  final EntryType type;
}

final class EntryCategorySelected extends EntryEvent {
  const EntryCategorySelected(this.categoryId);

  final String categoryId;
}

final class EntryDateSelected extends EntryEvent {
  const EntryDateSelected(this.date);

  final DateTime date;
}

final class EntryLedgerUpdated extends EntryEvent {
  const EntryLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class EntrySaveRequested extends EntryEvent {
  const EntrySaveRequested();
}

final class EntryDeleteRequested extends EntryEvent {
  const EntryDeleteRequested();
}

final class EntryEffectHandled extends EntryEvent {
  const EntryEffectHandled(this.id);

  final int id;
}
