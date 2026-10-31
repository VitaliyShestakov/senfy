import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/failure_state.dart';

enum AppPhase { loading, onboarding, startupPaywall, home, failure }

final class AppState implements AppFailureState {
  const AppState({this.phase = .loading, this.ledger, this.error});

  final AppPhase phase;
  final Ledger? ledger;
  @override
  final DomainFailure? error;

  AppState copyWith({
    AppPhase? phase,
    Ledger? ledger,
    DomainFailure? error,
    bool clearError = false,
  }) => .new(
    phase: phase ?? this.phase,
    ledger: ledger ?? this.ledger,
    error: clearError ? null : error ?? this.error,
  );
}
