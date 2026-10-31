import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_tab.dart';

sealed class HomeEvent {
  const HomeEvent();
}

final class HomeDiscoveryRequested extends HomeEvent {
  const HomeDiscoveryRequested();
}

final class HomeDiscoveryPresented extends HomeEvent {
  const HomeDiscoveryPresented();
}

final class HomeDiscoveryDismissed extends HomeEvent {
  const HomeDiscoveryDismissed();
}

final class HomeDiscoveryCompleted extends HomeEvent {
  const HomeDiscoveryCompleted();
}

final class HomeLedgerUpdated extends HomeEvent {
  const HomeLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class HomeTabSelected extends HomeEvent {
  const HomeTabSelected(this.tab);

  final HomeTab tab;
}

final class HomePeriodSelected extends HomeEvent {
  const HomePeriodSelected(this.period, {required this.tab});

  final DateTime period;
  final HomeTab tab;
}

final class HomePeriodModeSelected extends HomeEvent {
  const HomePeriodModeSelected(this.yearly, {required this.tab});

  final bool yearly;
  final HomeTab tab;
}

final class HomeSearchChanged extends HomeEvent {
  const HomeSearchChanged(this.query);

  final String query;
}

final class HomeTypeFilterSelected extends HomeEvent {
  const HomeTypeFilterSelected(this.type);

  final EntryType? type;
}

final class HomeCategoriesFilterSelected extends HomeEvent {
  HomeCategoriesFilterSelected(Iterable<String> categoryIds)
    : categoryIds = Set<String>.unmodifiable(categoryIds);

  final Set<String> categoryIds;
}

final class HomeCategoryDrilledDown extends HomeEvent {
  const HomeCategoryDrilledDown(this.categoryId);

  final String categoryId;
}

final class HomeFiltersResetRequested extends HomeEvent {
  const HomeFiltersResetRequested();
}

final class HomeUndoRequested extends HomeEvent {
  const HomeUndoRequested(this.entry, this.currency);

  final Transaction entry;
  final Currency currency;
}

final class HomeEffectHandled extends HomeEvent {
  const HomeEffectHandled(this.id);

  final int id;
}
