import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/domain/premium_preview.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/presentation/failure_state.dart';

enum ReviewAccessOperation { idle, activating, checking, disconnecting }

final class SubscriptionState implements AppFailureState {
  const SubscriptionState({
    required this.details,
    required this.plans,
    this.offering,
    this.loadingOffering = false,
    this.selectedPlan = .annual,
    this.busy = false,
    this.error,
    this.effect,
    this.previewMode,
    this.reviewOperation = .idle,
  });

  final SubscriptionDetails details;
  final List<SubscriptionPlan> plans;
  final SubscriptionOffering? offering;
  final bool loadingOffering;
  final SubscriptionPlan selectedPlan;
  final bool busy;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;
  final PremiumPreviewMode? previewMode;
  final ReviewAccessOperation reviewOperation;

  PremiumStatus get status => details.status;

  bool get isPremium => status == .active;

  bool get isReviewSession => details.reviewAccess == .connected;

  SubscriptionState copyWith({
    SubscriptionDetails? details,
    List<SubscriptionPlan>? plans,
    SubscriptionOffering? offering,
    bool? loadingOffering,
    SubscriptionPlan? selectedPlan,
    bool? busy,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
    PremiumPreviewMode? previewMode,
    ReviewAccessOperation? reviewOperation,
  }) => .new(
    details: details ?? this.details,
    plans: plans ?? this.plans,
    offering: offering ?? this.offering,
    loadingOffering: loadingOffering ?? this.loadingOffering,
    selectedPlan: selectedPlan ?? this.selectedPlan,
    busy: busy ?? this.busy,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
    previewMode: previewMode ?? this.previewMode,
    reviewOperation: reviewOperation ?? this.reviewOperation,
  );
}
