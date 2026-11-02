import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/shared/presentation/failure_state.dart';

enum AppPhase { loading, onboarding, startupPaywall, home, failure }

enum StartupPaywallStatus { pending, showing, completed }

final class AppState implements AppFailureState {
  const AppState({
    this.phase = .loading,
    this.startupPaywall = .pending,
    this.ledger,
    this.error,
  });

  final AppPhase phase;
  final StartupPaywallStatus startupPaywall;
  final Ledger? ledger;
  @override
  final DomainFailure? error;

  AppState copyWith({
    AppPhase? phase,
    StartupPaywallStatus? startupPaywall,
    Ledger? ledger,
    DomainFailure? error,
    bool clearError = false,
  }) => .new(
    phase: phase ?? this.phase,
    startupPaywall: startupPaywall ?? this.startupPaywall,
    ledger: ledger ?? this.ledger,
    error: clearError ? null : error ?? this.error,
  );
}
