import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/domain/premium_preview.dart';
import 'package:senfy/features/subscription/domain/review_access.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_event.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_state.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/platform/subscription_ui.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

export 'package:senfy/features/subscription/presentation/bloc/subscription_event.dart';
export 'package:senfy/features/subscription/presentation/bloc/subscription_state.dart';

final class SubscriptionBloc
    extends Bloc<SubscriptionEvent, SubscriptionState> {
  SubscriptionBloc(
    this.repository, {
    SubscriptionMode subscriptionMode = .enabled,
    this.ui = const UnavailableSubscriptionUi(),
    this.preview,
    this.reviewAccess,
  }) : super(
         SubscriptionState(
           details: repository.details,
           plans: repository.plans,
           subscriptionMode: subscriptionMode,
           previewMode: preview?.mode,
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
    on<SubscriptionEffectHandled>(_onEffectHandled);
    on<SubscriptionPreviewSelected>(_onPreviewSelected);
    on<SubscriptionReviewAccessActivated>(_onReviewAccessActivated);
    on<SubscriptionReviewAccessChecked>(_onReviewAccessChecked);
    on<SubscriptionReviewAccessDisconnected>(_onReviewAccessDisconnected);

    _subscription = repository.watchDetails().listen(_detailsChanged);
    add(const SubscriptionRefreshRequested());
  }

  final SubscriptionRepository repository;
  final SubscriptionUi ui;
  final PremiumPreviewController? preview;
  final ReviewAccessController? reviewAccess;
  late final StreamSubscription<SubscriptionDetails> _subscription;
  int _nextEffectId = 0;
  bool _refreshing = false;

  void _onPreviewSelected(
    SubscriptionPreviewSelected event,
    Emitter<SubscriptionState> emit,
  ) {
    final controller = preview;
    if (controller == null || state.busy || state.isReviewSession) {
      return;
    }
    controller.setMode(event.mode);
    emit(
      state.copyWith(
        details: repository.details,
        previewMode: controller.mode,
        clearError: true,
        clearEffect: true,
      ),
    );
  }

  void _detailsChanged(SubscriptionDetails details) {
    if (!isClosed) {
      add(SubscriptionDetailsChanged(details));
    }
  }

  void _onDetailsChanged(
    SubscriptionDetailsChanged event,
    Emitter<SubscriptionState> emit,
  ) {
    // Repository state may already be newer than a queued identity event.
    emit(state.copyWith(details: repository.details));
  }

  Future<void> _onRefreshRequested(
    SubscriptionRefreshRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    if (!state.subscriptionsEnabled || _refreshing) {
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
    if (!state.subscriptionsEnabled || state.loadingOffering || state.busy) {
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
    if (!state.subscriptionsEnabled || state.busy || state.isReviewSession) {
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
    if (!state.subscriptionsEnabled || state.busy || state.isReviewSession) {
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
    if (state.isReviewSession || state.reviewOperation != .idle) {
      return;
    }
    emit(state.copyWith(busy: true, clearError: true));
  }

  void _onUiFinished(
    SubscriptionUiFinished event,
    Emitter<SubscriptionState> emit,
  ) {
    if (state.isReviewSession || state.reviewOperation != .idle) {
      return;
    }
    _finish(event.result, emit);
  }

  void _onUiFailed(
    SubscriptionUiFailed event,
    Emitter<SubscriptionState> emit,
  ) {
    if (state.isReviewSession || state.reviewOperation != .idle) {
      return;
    }
    _emitFailure(event.failure, emit);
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

  Future<void> _onReviewAccessActivated(
    SubscriptionReviewAccessActivated event,
    Emitter<SubscriptionState> emit,
  ) => _runReviewOperation(
    .activating,
    emit,
    (controller) => controller.activateReviewAccess(event.code),
  );

  Future<void> _onReviewAccessChecked(
    SubscriptionReviewAccessChecked event,
    Emitter<SubscriptionState> emit,
  ) => _runReviewOperation(
    .checking,
    emit,
    (controller) => controller.checkReviewAccess(),
  );

  Future<void> _onReviewAccessDisconnected(
    SubscriptionReviewAccessDisconnected event,
    Emitter<SubscriptionState> emit,
  ) => _runReviewOperation(
    .disconnecting,
    emit,
    (controller) => controller.disconnectReviewAccess(),
    feedback: .disconnected,
  );

  Future<void> _runReviewOperation(
    ReviewAccessOperation operation,
    Emitter<SubscriptionState> emit,
    Future<void> Function(ReviewAccessController controller) action, {
    ReviewAccessFeedback? feedback,
  }) async {
    final controller = reviewAccess;
    if (controller == null ||
        state.busy ||
        state.loadingOffering ||
        (operation != .activating && !state.isReviewSession)) {
      return;
    }
    emit(
      state.copyWith(
        busy: true,
        reviewOperation: operation,
        clearError: true,
        clearEffect: true,
      ),
    );
    try {
      await action(controller);
      _finishReviewAccess(emit, feedback: feedback);
      if (feedback == .disconnected) {
        add(const SubscriptionRefreshRequested());
      }
    } catch (error) {
      _emitFailure(error, emit);
    }
  }

  void _finishReviewAccess(
    Emitter<SubscriptionState> emit, {
    ReviewAccessFeedback? feedback,
  }) {
    if (emit.isDone) {
      return;
    }
    final details = repository.details;
    if (feedback != .disconnected &&
        (details.status != .active || details.reviewAccess != .connected)) {
      _emitFailure(const DomainFailure(.reviewAccessNotGranted), emit);
      return;
    }
    emit(
      state.copyWith(
        details: details,
        busy: false,
        reviewOperation: .idle,
        clearError: true,
        effect: ReviewAccessFeedbackEffect(
          ++_nextEffectId,
          feedback ?? .granted,
        ),
      ),
    );
  }

  void _emitFailure(Object error, Emitter<SubscriptionState> emit) {
    if (emit.isDone) {
      return;
    }
    final failure = _failure(error);
    // The access-code dialog renders activation errors beside its input.
    final notify = state.reviewOperation != .activating;
    emit(
      state.copyWith(
        busy: false,
        reviewOperation: .idle,
        details: repository.details,
        error: failure,
        clearEffect: !notify,
        effect: notify ? FailureEffect(++_nextEffectId, failure) : null,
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
