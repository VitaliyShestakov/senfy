import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class BudgetState implements AppFailureState {
  const BudgetState({
    required this.ledger,
    this.original,
    required this.month,
    this.categoryId,
    this.amount = '',
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final CategoryBudget? original;
  final DateTime month;
  final String? categoryId;
  final String amount;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  DomainFailure? get amountError => switch (error?.code) {
    .amount || .precision || .overflow => error,
    _ => null,
  };

  List<Category> get categories => List<Category>.unmodifiable(
    ledger.categories.where(
      (category) =>
          category.type == .expense &&
          (!category.archived || category.id == categoryId),
    ),
  );

  BudgetState copyWith({
    Ledger? ledger,
    CategoryBudget? original,
    bool clearOriginal = false,
    DateTime? month,
    String? categoryId,
    bool clearCategoryId = false,
    String? amount,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    original: clearOriginal ? null : original ?? this.original,
    month: month ?? this.month,
    categoryId: clearCategoryId ? null : categoryId ?? this.categoryId,
    amount: amount ?? this.amount,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
