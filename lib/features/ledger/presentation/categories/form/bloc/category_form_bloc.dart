import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/categories/form/bloc/category_form_event.dart';
import 'package:cashify/features/ledger/presentation/categories/form/bloc/category_form_state.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/ledger/presentation/categories/form/bloc/category_form_event.dart';
export 'package:cashify/features/ledger/presentation/categories/form/bloc/category_form_state.dart';

final class CategoryFormBloc
    extends Bloc<CategoryFormEvent, CategoryFormState> {
  CategoryFormBloc({
    required this._repository,
    required Ledger ledger,
    required EntryType type,
    Category? category,
  }) : super(
         CategoryFormState(
           ledger: ledger,
           original: category,
           id:
               category?.id ??
               'category_${DateTime.now().microsecondsSinceEpoch}',
           type: category?.type ?? type,
           name: category?.name ?? '',
           icon: category?.icon ?? .other,
           color: category?.color ?? categoryColors.first,
         ),
       ) {
    on<CategoryNameChanged>(_onCategoryNameChanged);
    on<CategoryTypeSelected>(_onCategoryTypeSelected);
    on<CategoryIconSelected>(_onCategoryIconSelected);
    on<CategoryColorSelected>(_onCategoryColorSelected);
    on<CategoryFormLedgerUpdated>(_onCategoryFormLedgerUpdated);
    on<CategorySaveRequested>(_onCategorySaveRequested);
    on<CategoryFormEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  int _nextEffectId = 0;

  void _onCategoryNameChanged(
    CategoryNameChanged event,
    Emitter<CategoryFormState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(name: event.name, status: .idle, clearError: true));
  }

  void _onCategoryTypeSelected(
    CategoryTypeSelected event,
    Emitter<CategoryFormState> emit,
  ) {
    if (state.busy || state.original != null) {
      return;
    }
    emit(state.copyWith(type: event.type, clearError: true));
  }

  void _onCategoryIconSelected(
    CategoryIconSelected event,
    Emitter<CategoryFormState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(icon: event.icon, clearError: true));
  }

  void _onCategoryColorSelected(
    CategoryColorSelected event,
    Emitter<CategoryFormState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(color: event.color, clearError: true));
  }

  void _onCategoryFormLedgerUpdated(
    CategoryFormLedgerUpdated event,
    Emitter<CategoryFormState> emit,
  ) {
    emit(state.copyWith(ledger: event.ledger));
  }

  Future<void> _onCategorySaveRequested(
    CategorySaveRequested event,
    Emitter<CategoryFormState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    final draft = state;
    try {
      if (draft.name.trim().isEmpty) {
        throw const DomainFailure(.categoryName);
      }
      await _repository.saveCategory(
        Category(
          id: draft.id,
          type: draft.type,
          name: draft.name.trim(),
          icon: draft.icon,
          color: draft.color,
          archived: draft.original?.archived ?? false,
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

  void _onEffectHandled(
    CategoryFormEffectHandled event,
    Emitter<CategoryFormState> emit,
  ) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<CategoryFormState> emit, {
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
