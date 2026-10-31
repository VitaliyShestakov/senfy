import 'package:cashify/core/amount_input.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class EntryState implements AppFailureState {
  const EntryState({
    required this.ledger,
    this.original,
    required this.id,
    this.type = .expense,
    required this.date,
    this.categoryId,
    this.amount = '',
    this.note = '',
    this.validationRequested = false,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final Transaction? original;
  final String id;
  final EntryType type;
  final DateTime date;
  final String? categoryId;
  final String amount;
  final String note;
  final bool validationRequested;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  DomainFailure? get formError => switch (error?.code) {
    .amount || .precision => null,
    _ => error,
  };

  List<Category> get categories => List<Category>.unmodifiable(
    ledger.categories.where(
      (category) =>
          category.type == type &&
          (!category.archived || category.id == original?.categoryId),
    ),
  );

  DomainFailure? get amountError {
    if (!validationRequested) {
      return null;
    }
    try {
      parseMoney(amountInputForValidation(amount), ledger.currency);
      return null;
    } on DomainFailure catch (failure) {
      return failure;
    }
  }

  EntryState copyWith({
    Ledger? ledger,
    Transaction? original,
    bool clearOriginal = false,
    String? id,
    EntryType? type,
    DateTime? date,
    String? categoryId,
    bool clearCategoryId = false,
    String? amount,
    String? note,
    bool? validationRequested,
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
    date: date ?? this.date,
    categoryId: clearCategoryId ? null : categoryId ?? this.categoryId,
    amount: amount ?? this.amount,
    note: note ?? this.note,
    validationRequested: validationRequested ?? this.validationRequested,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
