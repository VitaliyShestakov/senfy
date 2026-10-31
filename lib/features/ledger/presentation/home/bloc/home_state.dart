import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/reports.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_period.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_tab.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

enum HomeDiscoveryStatus { checking, eligible, presented, completed }

final class HomeState implements AppFailureState {
  HomeState({
    required this.ledger,
    required this.overviewPeriod,
    required this.historyPeriod,
    this.tab = .overview,
    this.discovery = .checking,
    Set<String> categoryIds = const {},
    this.type,
    this.query = '',
    this.status = .idle,
    this.error,
    this.effect,
  }) : categoryIds = Set<String>.unmodifiable(categoryIds);

  factory HomeState.initial({required Ledger ledger, DateTime? now}) {
    final current = now ?? DateTime.now();
    final period = HomePeriod(date: DateTime(current.year, current.month));
    return .new(ledger: ledger, overviewPeriod: period, historyPeriod: period);
  }

  final Ledger ledger;
  final HomePeriod overviewPeriod;
  final HomePeriod historyPeriod;
  final HomeTab tab;
  final HomeDiscoveryStatus discovery;
  final Set<String> categoryIds;
  final EntryType? type;
  final String query;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;

  bool get busy => status == .submitting;

  HomePeriod get selectedPeriod =>
      tab == .history ? historyPeriod : overviewPeriod;

  DateTime get period => selectedPeriod.date;

  bool get yearly => selectedPeriod.yearly;

  List<Transaction> get records => List<Transaction>.unmodifiable(
    ledger.inPeriod(overviewPeriod.date, overviewPeriod.yearly),
  );

  PeriodSummary get summary => PeriodSummary(records);

  bool get hasHistoryFilters =>
      type != null || categoryIds.isNotEmpty || query.isNotEmpty;

  List<Category> get selectedHistoryCategories => List<Category>.unmodifiable(
    ledger.categories.where((category) => categoryIds.contains(category.id)),
  );

  List<Category> get historyCategories => List<Category>.unmodifiable(
    ledger.categories.where(
      (category) => type == null || category.type == type,
    ),
  );

  List<Transaction> get filteredRecords {
    final result = <Transaction>[];
    final normalizedQuery = query.toLowerCase();
    for (final entry in ledger.inPeriod(
      historyPeriod.date,
      historyPeriod.yearly,
    )) {
      if (categoryIds.isNotEmpty && !categoryIds.contains(entry.categoryId)) {
        continue;
      }
      if (type != null && entry.type != type) {
        continue;
      }
      if (!entry.note.toLowerCase().contains(normalizedQuery)) {
        continue;
      }
      result.add(entry);
    }
    return List<Transaction>.unmodifiable(result);
  }

  int get historyCount => filteredRecords.length;

  Map<String, List<Transaction>> get history {
    final groups = <String, List<Transaction>>{};
    for (final entry in filteredRecords) {
      groups.putIfAbsent(entry.date, () => <Transaction>[]).add(entry);
    }
    return Map<String, List<Transaction>>.unmodifiable(
      <String, List<Transaction>>{
        for (final group in groups.entries)
          group.key: List<Transaction>.unmodifiable(group.value),
      },
    );
  }

  HomeState copyWith({
    Ledger? ledger,
    HomePeriod? overviewPeriod,
    HomePeriod? historyPeriod,
    HomeTab? tab,
    HomeDiscoveryStatus? discovery,
    Set<String>? categoryIds,
    EntryType? type,
    bool clearType = false,
    String? query,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
  }) => .new(
    ledger: ledger ?? this.ledger,
    overviewPeriod: overviewPeriod ?? this.overviewPeriod,
    historyPeriod: historyPeriod ?? this.historyPeriod,
    tab: tab ?? this.tab,
    discovery: discovery ?? this.discovery,
    categoryIds: categoryIds ?? this.categoryIds,
    type: clearType ? null : type ?? this.type,
    query: query ?? this.query,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
  );
}
