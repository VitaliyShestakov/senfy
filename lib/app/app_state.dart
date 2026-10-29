import '../features/ledger/domain/ledger.dart';

enum AppPhase { loading, onboarding, startupPaywall, home, failure }

final class AppState {
  const AppState({
    this.phase = .loading,
    this.ledger,
    this.error,
  });

  final AppPhase phase;
  final Ledger? ledger;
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
