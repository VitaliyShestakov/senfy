import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/reports.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class CurrencyState implements AppFailureState {
  const CurrencyState({
    required this.ledger,
    required this.target,
    this.rate = '',
    this.preview,
    this.status = .idle,
    this.error,
    this.effect,
  });

  final Ledger ledger;
  final Currency target;
  final String rate;
  final ConversionPreview? preview;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  bool get hasData => ledger.entries.isNotEmpty || ledger.budgets.isNotEmpty;

  List<ConversionLine> get conversionLines {
    final current = preview;
    if (current == null) {
      return const [];
    }
    final before = current.original;
    final after = current.converted;
    final original = PeriodSummary(before.entries);
    final converted = PeriodSummary(after.entries);
    return List<ConversionLine>.unmodifiable([
      ConversionLine(.expenses, original.expense, converted.expense),
      ConversionLine(.income, original.income, converted.income),
      for (var i = 0; i < before.entries.length && i < 2; i++)
        ConversionLine(
          .transaction,
          before.entries[i].amount,
          after.entries[i].amount,
          categoryId: before.entries[i].categoryId,
        ),
      for (var i = 0; i < before.budgets.length && i < 2; i++)
        ConversionLine(
          .budget,
          before.budgets[i].amount,
          after.budgets[i].amount,
          categoryId: before.budgets[i].categoryId,
        ),
    ]);
  }

  CurrencyState copyWith({
    Ledger? ledger,
    Currency? target,
    String? rate,
    ConversionPreview? preview,
    bool clearPreview = false,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    target: target ?? this.target,
    rate: rate ?? this.rate,
    preview: clearPreview ? null : preview ?? this.preview,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}

enum ConversionLineKind { expenses, income, transaction, budget }

final class ConversionLine {
  const ConversionLine(this.kind, this.before, this.after, {this.categoryId});

  final ConversionLineKind kind;
  final int before;
  final int after;
  final String? categoryId;
}
