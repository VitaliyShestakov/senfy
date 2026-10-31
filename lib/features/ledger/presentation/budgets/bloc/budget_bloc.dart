import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/budgets/bloc/budget_event.dart';
import 'package:cashify/features/ledger/presentation/budgets/bloc/budget_state.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/ledger/presentation/budgets/bloc/budget_event.dart';
export 'package:cashify/features/ledger/presentation/budgets/bloc/budget_state.dart';

final class BudgetBloc extends Bloc<BudgetEvent, BudgetState> {
  BudgetBloc({
    required this._repository,
    required Ledger ledger,
    required DateTime month,
    CategoryBudget? budget,
  }) : super(
         BudgetState(
           ledger: ledger,
           original: budget,
           month: month,
           categoryId: budget?.categoryId,
           amount: budget == null ? '' : ledger.currency.input(budget.amount),
         ),
       ) {
    on<BudgetAmountChanged>(_onBudgetAmountChanged);
    on<BudgetCategorySelected>(_onBudgetCategorySelected);
    on<BudgetLedgerUpdated>(_onBudgetLedgerUpdated);
    on<BudgetSaveRequested>(_onBudgetSaveRequested);
    on<BudgetDeleteRequested>(_onBudgetDeleteRequested);
    on<BudgetEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  int _nextEffectId = 0;

  void _onBudgetAmountChanged(
    BudgetAmountChanged event,
    Emitter<BudgetState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(amount: event.amount, status: .idle, clearError: true));
  }

  void _onBudgetCategorySelected(
    BudgetCategorySelected event,
    Emitter<BudgetState> emit,
  ) {
    if (state.busy || state.original != null) {
      return;
    }
    emit(
      state.copyWith(
        categoryId: event.categoryId,
        clearCategoryId: event.categoryId == null,
        clearError: true,
      ),
    );
  }

  void _onBudgetLedgerUpdated(
    BudgetLedgerUpdated event,
    Emitter<BudgetState> emit,
  ) {
    emit(state.copyWith(ledger: event.ledger));
  }

  Future<void> _onBudgetSaveRequested(
    BudgetSaveRequested event,
    Emitter<BudgetState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    final draft = state;
    try {
      if (draft.categoryId == null) {
        throw const DomainFailure(.category);
      }
      await _repository.saveBudget(
        CategoryBudget(
          categoryId: draft.categoryId!,
          month: monthKey(draft.month),
          amount: parseMoney(draft.amount, draft.ledger.currency),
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

  Future<void> _onBudgetDeleteRequested(
    BudgetDeleteRequested event,
    Emitter<BudgetState> emit,
  ) async {
    if (state.busy || state.original == null) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      await _repository.deleteBudget(state.original!);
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

  void _onEffectHandled(BudgetEffectHandled event, Emitter<BudgetState> emit) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<BudgetState> emit, {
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
