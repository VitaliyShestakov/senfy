import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class CategoryFormState implements AppFailureState {
  const CategoryFormState({
    required this.ledger,
    this.original,
    required this.id,
    this.type = .expense,
    this.name = '',
    this.icon = .other,
    required this.color,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final Category? original;
  final String id;
  final EntryType type;
  final String name;
  final CategoryIcon icon;
  final int color;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  CategoryFormState copyWith({
    Ledger? ledger,
    Category? original,
    bool clearOriginal = false,
    String? id,
    EntryType? type,
    String? name,
    CategoryIcon? icon,
    int? color,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    original: clearOriginal ? null : original ?? this.original,
    id: id ?? this.id,
    type: type ?? this.type,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    color: color ?? this.color,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
