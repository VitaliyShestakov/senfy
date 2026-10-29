import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/presentation_effect.dart';
import '../../../core/failures.dart';
import '../domain/subscription.dart';
import 'subscription_event.dart';
import 'subscription_state.dart';
import 'subscription_ui.dart';

export 'subscription_event.dart';
export 'subscription_state.dart';

final class SubscriptionBloc
    extends Bloc<SubscriptionEvent, SubscriptionState> {
  SubscriptionBloc(
    this.repository, {
    this.ui = const UnavailableSubscriptionUi(),
  }) : super(
         SubscriptionState(
           details: repository.details,
           plans: repository.plans,
         ),
       ) {
    on<SubscriptionDetailsChanged>(_onDetailsChanged);
    on<SubscriptionRefreshRequested>(_onRefreshRequested);
    on<SubscriptionOfferingRequested>(_onOfferingRequested);
    on<SubscriptionPlanSelected>(_onPlanSelected);
    on<SubscriptionPurchaseRequested>(_onPurchaseRequested);
    on<SubscriptionRestoreRequested>(_onRestoreRequested);
    on<SubscriptionUiStarted>(_onUiStarted);
    on<SubscriptionUiFinished>(_onUiFinished);
    on<SubscriptionUiFailed>(_onUiFailed);
    on<SubscriptionCustomerCenterRequested>(_onCustomerCenterRequested);
    on<SubscriptionEffectHandled>(_onEffectHandled);

    _subscription = repository.watchDetails().listen(_detailsChanged);
    add(const SubscriptionRefreshRequested());
  }

  final SubscriptionRepository repository;
  final SubscriptionUi ui;
  late final StreamSubscription<SubscriptionDetails> _subscription;
  int _nextEffectId = 0;
  bool _refreshing = false;

  void _detailsChanged(SubscriptionDetails details) {
    if (!isClosed) {
      add(SubscriptionDetailsChanged(details));
    }
  }

  void _onDetailsChanged(
    SubscriptionDetailsChanged event,
    Emitter<SubscriptionState> emit,
  ) {
    emit(state.copyWith(details: event.details));
  }

  Future<void> _onRefreshRequested(
    SubscriptionRefreshRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    if (_refreshing) {
      return;
    }
    _refreshing = true;
    try {
      await repository.refresh();
      if (!emit.isDone) {
        emit(state.copyWith(details: repository.details));
      }
    } catch (_) {
      // Background refresh must never block local data or revoke cached access.
      // Explicit paywall and restore actions surface actionable errors.
    } finally {
      _refreshing = false;
    }
  }

  Future<void> _onOfferingRequested(
    SubscriptionOfferingRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    if (state.loadingOffering || state.busy) {
      return;
    }
    emit(state.copyWith(loadingOffering: true, clearError: true));
    add(const SubscriptionRefreshRequested());
    try {
      await ui.configureLanguage(event.language);
      final offering = await repository.loadOffering();
      if (emit.isDone) {
        return;
      }
      final plans = List<SubscriptionPlan>.unmodifiable(
        offering.options.map((option) => option.plan),
      );
      emit(
        state.copyWith(
          offering: offering,
          plans: plans,
          selectedPlan: plans.contains(SubscriptionPlan.annual)
              ? .annual
              : plans.isEmpty
              ? state.selectedPlan
              : plans.first,
          loadingOffering: false,
          clearError: true,
        ),
      );
    } catch (error) {
      if (!emit.isDone) {
        emit(state.copyWith(loadingOffering: false, error: _failure(error)));
      }
    }
  }

  void _onPlanSelected(
    SubscriptionPlanSelected event,
    Emitter<SubscriptionState> emit,
  ) {
    if (!state.busy && state.plans.contains(event.plan)) {
      emit(state.copyWith(selectedPlan: event.plan, clearError: true));
    }
  }

  Future<void> _onPurchaseRequested(
    SubscriptionPurchaseRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(busy: true, clearError: true));
    try {
      _finish(await repository.purchase(state.selectedPlan), emit);
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  Future<void> _onRestoreRequested(
    SubscriptionRestoreRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(busy: true, clearError: true));
    try {
      _finish(await repository.restore(), emit);
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  void _onUiStarted(
    SubscriptionUiStarted event,
    Emitter<SubscriptionState> emit,
  ) {
    emit(state.copyWith(busy: true, clearError: true));
  }

  void _onUiFinished(
    SubscriptionUiFinished event,
    Emitter<SubscriptionState> emit,
  ) {
    _finish(event.result, emit);
  }

  void _onUiFailed(
    SubscriptionUiFailed event,
    Emitter<SubscriptionState> emit,
  ) {
    _emitFailure(event.failure, emit);
  }

  Future<void> _onCustomerCenterRequested(
    SubscriptionCustomerCenterRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(busy: true, clearError: true));
    try {
      await ui.configureLanguage(event.language);
      await ui.presentCustomerCenter();
      await repository.refresh();
      if (!emit.isDone) {
        emit(state.copyWith(busy: false, details: repository.details));
      }
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  void _finish(
    SubscriptionActionResult result,
    Emitter<SubscriptionState> emit,
  ) {
    if (!emit.isDone) {
      emit(
        state.copyWith(
          busy: false,
          details: repository.details,
          clearError: true,
          clearEffect: result == .cancelled,
          effect: result == .cancelled
              ? null
              : SubscriptionFeedbackEffect(++_nextEffectId, result),
        ),
      );
    }
  }

  static DomainFailure _failure(Object error) =>
      error is DomainFailure ? error : const DomainFailure(.subscription);

  void _emitFailure(Object error, Emitter<SubscriptionState> emit) {
    if (emit.isDone) {
      return;
    }
    final failure = _failure(error);
    emit(
      state.copyWith(
        busy: false,
        error: failure,
        effect: FailureEffect(++_nextEffectId, failure),
      ),
    );
  }

  void _onEffectHandled(
    SubscriptionEffectHandled event,
    Emitter<SubscriptionState> emit,
  ) {
    if (state.effect?.id == event.id) {
      emit(state.copyWith(clearEffect: true));
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await super.close();
  }
}
