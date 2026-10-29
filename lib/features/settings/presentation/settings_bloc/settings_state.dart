import '../../../../app/presentation_effect.dart';
import '../../../../shared/presentation/failure_state.dart';
import '../../../../shared/presentation/operation_status.dart';
import '../../../ledger/domain/ledger.dart';

final class SettingsState implements AppFailureState {
  const SettingsState({
    required this.ledger,
    this.pendingRestore,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final Ledger? pendingRestore;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  SettingsState copyWith({
    Ledger? ledger,
    Ledger? pendingRestore,
    bool clearPendingRestore = false,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    pendingRestore: clearPendingRestore
        ? null
        : pendingRestore ?? this.pendingRestore,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
