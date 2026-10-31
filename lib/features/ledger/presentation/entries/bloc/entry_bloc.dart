import 'package:cashify/core/amount_input.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/entries/bloc/entry_event.dart';
import 'package:cashify/features/ledger/presentation/entries/bloc/entry_state.dart';
import 'package:cashify/features/ledger/presentation/entries/entry_effect.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/ledger/presentation/entries/bloc/entry_event.dart';
export 'package:cashify/features/ledger/presentation/entries/bloc/entry_state.dart';

final class EntryBloc extends Bloc<EntryEvent, EntryState> {
  EntryBloc({
    required this._repository,
    required Ledger ledger,
    Transaction? entry,
  }) : super(
         EntryState(
           ledger: ledger,
           original: entry,
           id: entry?.id ?? 'entry_${DateTime.now().microsecondsSinceEpoch}',
           type: entry?.type ?? .expense,
           date: entry == null ? DateTime.now() : parseDate(entry.date),
           categoryId: entry?.categoryId,
           amount: entry == null ? '' : ledger.currency.input(entry.amount),
           note: entry?.note ?? '',
         ),
       ) {
    on<EntryAmountChanged>(_onEntryAmountChanged);
    on<EntryAmountKeyPressed>(_onEntryAmountKeyPressed);
    on<EntryAmountCleared>(_onEntryAmountCleared);
    on<EntryNoteChanged>(_onEntryNoteChanged);
    on<EntryTypeSelected>(_onEntryTypeSelected);
    on<EntryCategorySelected>(_onEntryCategorySelected);
    on<EntryDateSelected>(_onEntryDateSelected);
    on<EntryLedgerUpdated>(_onEntryLedgerUpdated);
    on<EntrySaveRequested>(_onEntrySaveRequested);
    on<EntryDeleteRequested>(_onEntryDeleteRequested);
    on<EntryEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  int _nextEffectId = 0;

  void _onEntryAmountChanged(
    EntryAmountChanged event,
    Emitter<EntryState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(amount: event.amount, status: .idle, clearError: true));
  }

  void _onEntryAmountKeyPressed(
    EntryAmountKeyPressed event,
    Emitter<EntryState> emit,
  ) {
    if (state.busy ||
        (event.key == .decimal && state.ledger.currency.digits == 0)) {
      return;
    }
    emit(
      state.copyWith(
        amount: applyAmountInputKey(
          state.amount,
          event.key,
          fractionDigits: state.ledger.currency.digits,
        ),
        status: .idle,
        clearError: true,
      ),
    );
  }

  void _onEntryAmountCleared(
    EntryAmountCleared event,
    Emitter<EntryState> emit,
  ) {
    if (!state.busy) {
      emit(state.copyWith(amount: '', status: .idle, clearError: true));
    }
  }

  void _onEntryNoteChanged(EntryNoteChanged event, Emitter<EntryState> emit) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(note: event.note, status: .idle, clearError: true));
  }

  void _onEntryTypeSelected(EntryTypeSelected event, Emitter<EntryState> emit) {
    if (state.busy || event.type == state.type) {
      return;
    }
    emit(
      state.copyWith(
        type: event.type,
        clearCategoryId: true,
        status: .idle,
        clearError: true,
      ),
    );
  }

  void _onEntryCategorySelected(
    EntryCategorySelected event,
    Emitter<EntryState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(categoryId: event.categoryId, clearError: true));
  }

  void _onEntryDateSelected(EntryDateSelected event, Emitter<EntryState> emit) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(date: event.date, clearError: true));
  }

  void _onEntryLedgerUpdated(
    EntryLedgerUpdated event,
    Emitter<EntryState> emit,
  ) {
    final valid = event.ledger.categories.any(
      (category) =>
          category.id == state.categoryId &&
          category.type == state.type &&
          (!category.archived || category.id == state.original?.categoryId),
    );
    emit(state.copyWith(ledger: event.ledger, clearCategoryId: !valid));
  }

  Future<void> _onEntrySaveRequested(
    EntrySaveRequested event,
    Emitter<EntryState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(
      state.copyWith(
        status: .submitting,
        validationRequested: true,
        clearError: true,
      ),
    );
    final draft = state;
    try {
      final amount = parseMoney(
        amountInputForValidation(draft.amount),
        draft.ledger.currency,
      );
      if (draft.categoryId == null) {
        throw const DomainFailure(.category);
      }
      await _repository.saveEntry(
        Transaction(
          id: draft.id,
          type: draft.type,
          amount: amount,
          categoryId: draft.categoryId!,
          date: dateKey(draft.date),
          note: draft.note.trim(),
        ),
      );
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: .success,
            effect: CloseFormEffect(++_nextEffectId),
          ),
        );
      }
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  Future<void> _onEntryDeleteRequested(
    EntryDeleteRequested event,
    Emitter<EntryState> emit,
  ) async {
    if (state.busy || state.original == null) {
      return;
    }
    final original = state.original!;
    final currency = state.ledger.settings.currency;
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      await _repository.deleteEntry(original.id);
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: .success,
            effect: EntryDeletedEffect(++_nextEffectId, original, currency),
          ),
        );
      }
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  void _onEffectHandled(EntryEffectHandled event, Emitter<EntryState> emit) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<EntryState> emit, {
    bool notify = false,
  }) {
    if (emit.isDone) {
      return;
    }
    if (error is PremiumRequired) {
      emit(
        state.copyWith(
          status: .idle,
          clearError: true,
          effect: PaywallRequestedEffect(++_nextEffectId, error.feature),
        ),
      );
      return;
    }
    final failure = presentationFailure(error);
    emit(
      state.copyWith(
        status: .failure,
        error: failure,
        effect: notify ? FailureEffect(++_nextEffectId, failure) : null,
      ),
    );
  }
}
