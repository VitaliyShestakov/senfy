import 'package:cashify/features/ledger/presentation/history/bloc/history_category_filter_event.dart';
import 'package:cashify/features/ledger/presentation/history/bloc/history_category_filter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/ledger/presentation/history/bloc/history_category_filter_event.dart';
export 'package:cashify/features/ledger/presentation/history/bloc/history_category_filter_state.dart';

final class HistoryCategoryFilterBloc
    extends Bloc<HistoryCategoryFilterEvent, HistoryCategoryFilterState> {
  HistoryCategoryFilterBloc({
    required List<HistoryCategoryOption> options,
    Set<String> selectedCategoryIds = const {},
  }) : super(
         HistoryCategoryFilterState(
           options: List<HistoryCategoryOption>.unmodifiable(options),
           selectedCategoryIds: selectedCategoryIds,
         ),
       ) {
    on<HistoryCategorySearchChanged>(_onSearchChanged);
    on<HistoryCategoryOptionsChanged>(_onOptionsChanged);
    on<HistoryCategoryToggled>(_onCategoryToggled);
    on<HistoryAllCategoriesSelected>(_onAllCategoriesSelected);
  }

  void _onSearchChanged(
    HistoryCategorySearchChanged event,
    Emitter<HistoryCategoryFilterState> emit,
  ) {
    emit(state.copyWith(query: event.query));
  }

  void _onOptionsChanged(
    HistoryCategoryOptionsChanged event,
    Emitter<HistoryCategoryFilterState> emit,
  ) {
    emit(
      state.copyWith(
        options: List<HistoryCategoryOption>.unmodifiable(event.options),
        selectedCategoryIds: event.options
            .map((option) => option.category.id)
            .where(state.selectedCategoryIds.contains)
            .toSet(),
      ),
    );
  }

  void _onCategoryToggled(
    HistoryCategoryToggled event,
    Emitter<HistoryCategoryFilterState> emit,
  ) {
    if (!state.options.any(
      (option) => option.category.id == event.categoryId,
    )) {
      return;
    }

    final selection = Set<String>.of(state.selectedCategoryIds);
    if (!selection.remove(event.categoryId)) {
      selection.add(event.categoryId);
    }
    emit(state.copyWith(selectedCategoryIds: selection));
  }

  void _onAllCategoriesSelected(
    HistoryAllCategoriesSelected event,
    Emitter<HistoryCategoryFilterState> emit,
  ) {
    emit(state.copyWith(selectedCategoryIds: const {}));
  }
}
