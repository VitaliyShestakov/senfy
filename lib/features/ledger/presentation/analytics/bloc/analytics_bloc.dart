import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/presentation/analytics/analytics_effect.dart';
import 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_event.dart';
import 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_state.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

export 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_event.dart';
export 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_state.dart';

final class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  AnalyticsBloc({
    required this._repository,
    required this._access,
    required Ledger ledger,
    required DateTime period,
    required bool yearly,
    required PremiumStatus premium,
  }) : super(
         AnalyticsState(
           ledger: ledger,
           period: period,
           yearly: yearly,
           budgetMonth: period,
           premium: premium,
           subscriptionMode: _access.subscriptionMode,
         ),
       ) {
    on<AnalyticsLedgerUpdated>(_onAnalyticsLedgerUpdated);
    on<AnalyticsPeriodSelected>(_onAnalyticsPeriodSelected);
    on<AnalyticsPeriodModeSelected>(_onAnalyticsPeriodModeSelected);
    on<AnalyticsPremiumChanged>(_onAnalyticsPremiumChanged);
    on<BudgetMonthSelected>(_onBudgetMonthSelected);
    on<BudgetEditorRequested>(_onBudgetEditorRequested);
    on<PreviousBudgetsCopyRequested>(_onPreviousBudgetsCopyRequested);
    on<AnalyticsEffectHandled>(_onEffectHandled);
    on<ComparisonAccessRequested>(_onComparisonAccessRequested);
  }

  final LedgerRepository _repository;
  final PremiumAccessPolicy _access;
  int _nextEffectId = 0;

  void _onAnalyticsLedgerUpdated(
    AnalyticsLedgerUpdated event,
    Emitter<AnalyticsState> emit,
  ) {
    emit(state.copyWith(ledger: event.ledger));
  }

  void _onAnalyticsPeriodSelected(
    AnalyticsPeriodSelected event,
    Emitter<AnalyticsState> emit,
  ) {
    if (state.busy || !state.hasFullAccess) {
      return;
    }
    emit(state.copyWith(period: event.period));
  }

  void _onAnalyticsPeriodModeSelected(
    AnalyticsPeriodModeSelected event,
    Emitter<AnalyticsState> emit,
  ) {
    if (state.busy || !state.hasFullAccess) {
      return;
    }
    emit(state.copyWith(yearly: event.yearly));
  }

  void _onAnalyticsPremiumChanged(
    AnalyticsPremiumChanged event,
    Emitter<AnalyticsState> emit,
  ) {
    emit(state.copyWith(premium: event.premium));
  }

  void _onBudgetMonthSelected(
    BudgetMonthSelected event,
    Emitter<AnalyticsState> emit,
  ) {
    if (state.busy || !state.hasFullAccess) {
      return;
    }
    emit(state.copyWith(budgetMonth: event.month));
  }

  void _onBudgetEditorRequested(
    BudgetEditorRequested event,
    Emitter<AnalyticsState> emit,
  ) {
    if (state.busy || state.effect != null) {
      return;
    }
    try {
      _access.require(.budgets);
      emit(
        state.copyWith(
          effect: BudgetEditorRequestedEffect(
            ++_nextEffectId,
            state.budgetMonth,
            event.budget,
          ),
        ),
      );
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  Future<void> _onPreviousBudgetsCopyRequested(
    PreviousBudgetsCopyRequested event,
    Emitter<AnalyticsState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      await _repository.copyBudgets(state.budgetMonth);
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: .idle,
            effect: NoticeEffect(++_nextEffectId, .budgetsCopied),
          ),
        );
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  void _onComparisonAccessRequested(
    ComparisonAccessRequested event,
    Emitter<AnalyticsState> emit,
  ) {
    if (state.busy || state.effect != null || state.hasFullAccess) {
      return;
    }
    emit(
      state.copyWith(
        effect: PaywallRequestedEffect(++_nextEffectId, .comparisons),
      ),
    );
  }

  void _onEffectHandled(
    AnalyticsEffectHandled event,
    Emitter<AnalyticsState> emit,
  ) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<AnalyticsState> emit, {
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
