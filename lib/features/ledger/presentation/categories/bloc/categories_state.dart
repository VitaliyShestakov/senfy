import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class CategoriesState implements AppFailureState {
  const CategoriesState({
    required this.ledger,
    this.type = .expense,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final EntryType type;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  List<Category> get active => List<Category>.unmodifiable(
    ledger.categories.where(
      (category) => category.type == type && !category.archived,
    ),
  );

  List<Category> get archived => List<Category>.unmodifiable(
    ledger.categories.where(
      (category) => category.type == type && category.archived,
    ),
  );

  CategoriesState copyWith({
    Ledger? ledger,
    EntryType? type,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    type: type ?? this.type,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
