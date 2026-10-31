import 'package:cashify/core/platform/feature_discovery_preferences.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_event.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_state.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/ledger/presentation/home/bloc/home_event.dart';
export 'package:cashify/features/ledger/presentation/home/bloc/home_period.dart';
export 'package:cashify/features/ledger/presentation/home/bloc/home_state.dart';
export 'package:cashify/features/ledger/presentation/home/bloc/home_tab.dart';

final class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required this._repository,
    required Ledger ledger,
    this._discoveryPreferences = const DisabledFeatureDiscoveryPreferences(),
    DateTime? now,
  }) : super(HomeState.initial(ledger: ledger, now: now)) {
    on<HomeDiscoveryRequested>(_onDiscoveryRequested);
    on<HomeDiscoveryPresented>(_onDiscoveryPresented);
    on<HomeDiscoveryDismissed>(_onDiscoveryDismissed);
    on<HomeDiscoveryCompleted>(_onDiscoveryCompleted);
    on<HomeLedgerUpdated>(_onHomeLedgerUpdated);
    on<HomeTabSelected>(_onHomeTabSelected);
    on<HomePeriodSelected>(_onHomePeriodSelected);
    on<HomePeriodModeSelected>(_onHomePeriodModeSelected);
    on<HomeSearchChanged>(_onHomeSearchChanged);
    on<HomeTypeFilterSelected>(_onHomeTypeFilterSelected);
    on<HomeCategoriesFilterSelected>(_onHomeCategoriesFilterSelected);
    on<HomeCategoryDrilledDown>(_onHomeCategoryDrilledDown);
    on<HomeFiltersResetRequested>(_onFiltersResetRequested);
    on<HomeUndoRequested>(_onHomeUndoRequested);
    on<HomeEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  final FeatureDiscoveryPreferences _discoveryPreferences;
  bool _discoveryRequested = false;
  int _nextEffectId = 0;

  Future<void> _onDiscoveryRequested(
    HomeDiscoveryRequested event,
    Emitter<HomeState> emit,
  ) async {
    if (_discoveryRequested) {
      return;
    }
    _discoveryRequested = true;
    var shown = true;
    try {
      shown = await _discoveryPreferences.wasShown(.addTransaction);
    } catch (_) {
      // Optional hints must not block access when preferences are unavailable.
    }
    if (!emit.isDone) {
      emit(state.copyWith(discovery: shown ? .completed : .eligible));
    }
  }

  void _onDiscoveryPresented(
    HomeDiscoveryPresented event,
    Emitter<HomeState> emit,
  ) {
    if (state.discovery != .eligible) {
      return;
    }
    emit(state.copyWith(discovery: .presented));
  }

  Future<void> _onDiscoveryDismissed(
    HomeDiscoveryDismissed event,
    Emitter<HomeState> emit,
  ) async {
    if (state.discovery != .eligible && state.discovery != .presented) {
      return;
    }
    emit(state.copyWith(discovery: .completed));
    try {
      await _discoveryPreferences.markShown(.addTransaction);
    } catch (_) {
      // The hint remains consumed in this session if device storage fails.
    }
  }

  void _onDiscoveryCompleted(
    HomeDiscoveryCompleted event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(discovery: .completed));
  }

  void _onHomeLedgerUpdated(HomeLedgerUpdated event, Emitter<HomeState> emit) {
    emit(
      state.copyWith(
        ledger: event.ledger,
        categoryIds: _validCategoryIds(
          event.ledger,
          state.type,
          state.categoryIds,
        ),
      ),
    );
  }

  void _onHomeTabSelected(HomeTabSelected event, Emitter<HomeState> emit) {
    emit(state.copyWith(tab: event.tab));
  }

  void _onHomePeriodSelected(
    HomePeriodSelected event,
    Emitter<HomeState> emit,
  ) {
    switch (event.tab) {
      case .overview:
        emit(
          state.copyWith(
            overviewPeriod: state.overviewPeriod.copyWith(date: event.period),
          ),
        );
      case .history:
        emit(
          state.copyWith(
            historyPeriod: state.historyPeriod.copyWith(date: event.period),
          ),
        );
      case .analytics || .settings:
        return;
    }
  }

  void _onHomePeriodModeSelected(
    HomePeriodModeSelected event,
    Emitter<HomeState> emit,
  ) {
    switch (event.tab) {
      case .overview:
        emit(
          state.copyWith(
            overviewPeriod: state.overviewPeriod.copyWith(yearly: event.yearly),
          ),
        );
      case .history:
        emit(
          state.copyWith(
            historyPeriod: state.historyPeriod.copyWith(yearly: event.yearly),
          ),
        );
      case .analytics || .settings:
        return;
    }
  }

  void _onHomeSearchChanged(HomeSearchChanged event, Emitter<HomeState> emit) {
    emit(state.copyWith(query: event.query));
  }

  void _onHomeTypeFilterSelected(
    HomeTypeFilterSelected event,
    Emitter<HomeState> emit,
  ) {
    emit(
      state.copyWith(
        type: event.type,
        clearType: event.type == null,
        categoryIds: _validCategoryIds(
          state.ledger,
          event.type,
          state.categoryIds,
        ),
      ),
    );
  }

  void _onHomeCategoriesFilterSelected(
    HomeCategoriesFilterSelected event,
    Emitter<HomeState> emit,
  ) {
    emit(
      state.copyWith(
        categoryIds: _validCategoryIds(
          state.ledger,
          state.type,
          event.categoryIds,
        ),
      ),
    );
  }

  void _onFiltersResetRequested(
    HomeFiltersResetRequested event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(clearType: true, categoryIds: const {}, query: ''));
  }

  void _onHomeCategoryDrilledDown(
    HomeCategoryDrilledDown event,
    Emitter<HomeState> emit,
  ) {
    emit(
      state.copyWith(
        tab: .history,
        historyPeriod: state.overviewPeriod,
        categoryIds: {event.categoryId},
        type: .expense,
        query: '',
      ),
    );
  }

  Set<String> _validCategoryIds(
    Ledger ledger,
    EntryType? type,
    Set<String> categoryIds,
  ) => Set<String>.unmodifiable(
    ledger.categories
        .where(
          (category) =>
              categoryIds.contains(category.id) &&
              (type == null || category.type == type),
        )
        .map((category) => category.id),
  );

  Future<void> _onHomeUndoRequested(
    HomeUndoRequested event,
    Emitter<HomeState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      await _repository.undoDelete(event.entry, event.currency);
      if (!emit.isDone) {
        emit(state.copyWith(status: .idle));
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  void _onEffectHandled(HomeEffectHandled event, Emitter<HomeState> emit) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<HomeState> emit, {
    bool notify = false,
  }) {
    if (emit.isDone) {
      return;
    }
    final failure = presentationFailure(error);
    emit(
      state.copyWith(
        status: .failure,
        error: failure,
        effect: notify ? FailureEffect(++_nextEffectId, failure) : null,
      ),
    );
  }
}
