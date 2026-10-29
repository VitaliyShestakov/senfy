import '../../../../app/presentation_effect.dart';
import '../../../../shared/presentation/failure_state.dart';
import '../../../../shared/presentation/operation_status.dart';
import '../../../ledger/domain/ledger.dart';

final class OnboardingState implements AppFailureState {
  const OnboardingState({
    required this.settings,
    required this.language,
    required this.currency,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final AppSettings settings;
  final AppLanguage language;
  final Currency currency;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  OnboardingState copyWith({
    AppSettings? settings,
    AppLanguage? language,
    Currency? currency,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    settings: settings ?? this.settings,
    language: language ?? this.language,
    currency: currency ?? this.currency,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
