import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/categories/bloc/categories_event.dart';
import 'package:cashify/features/ledger/presentation/categories/bloc/categories_state.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/ledger/presentation/categories/bloc/categories_event.dart';
export 'package:cashify/features/ledger/presentation/categories/bloc/categories_state.dart';

final class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc({
    required this._repository,
    required Ledger ledger,
    EntryType initialType = .expense,
  }) : super(CategoriesState(ledger: ledger, type: initialType)) {
    on<CategoriesTypeSelected>(_onCategoriesTypeSelected);
    on<CategoriesLedgerUpdated>(_onCategoriesLedgerUpdated);
    on<CategoryArchiveToggled>(_onCategoryArchiveToggled);
    on<CategoriesEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  int _nextEffectId = 0;

  void _onCategoriesTypeSelected(
    CategoriesTypeSelected event,
    Emitter<CategoriesState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(type: event.type, clearError: true));
  }

  void _onCategoriesLedgerUpdated(
    CategoriesLedgerUpdated event,
    Emitter<CategoriesState> emit,
  ) {
    emit(state.copyWith(ledger: event.ledger));
  }

  Future<void> _onCategoryArchiveToggled(
    CategoryArchiveToggled event,
    Emitter<CategoriesState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      await _repository.saveCategory(
        event.category.copyWith(archived: !event.category.archived),
      );
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: .idle,
            effect: NoticeEffect(
              ++_nextEffectId,
              event.category.archived ? .categoryRestored : .categoryArchived,
            ),
          ),
        );
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  void _onEffectHandled(
    CategoriesEffectHandled event,
    Emitter<CategoriesState> emit,
  ) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<CategoriesState> emit, {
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
