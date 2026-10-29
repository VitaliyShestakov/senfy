import '../../../app/presentation_effect.dart';
import '../../../core/failures.dart';
import '../../../shared/presentation/failure_state.dart';
import '../domain/subscription.dart';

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

  PremiumStatus get status => details.status;

  bool get isPremium => status == .active;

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
  }) => .new(
    details: details ?? this.details,
    plans: plans ?? this.plans,
    offering: offering ?? this.offering,
    loadingOffering: loadingOffering ?? this.loadingOffering,
    selectedPlan: selectedPlan ?? this.selectedPlan,
    busy: busy ?? this.busy,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
