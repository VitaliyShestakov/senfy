import 'package:cashify/features/ledger/presentation/history/bloc/history_category_filter_state.dart';

sealed class HistoryCategoryFilterEvent {
  const HistoryCategoryFilterEvent();
}

final class HistoryCategorySearchChanged extends HistoryCategoryFilterEvent {
  const HistoryCategorySearchChanged(this.query);

  final String query;
}

final class HistoryCategoryOptionsChanged extends HistoryCategoryFilterEvent {
  const HistoryCategoryOptionsChanged({required this.options});

  final List<HistoryCategoryOption> options;
}

final class HistoryCategoryToggled extends HistoryCategoryFilterEvent {
  const HistoryCategoryToggled(this.categoryId);

  final String categoryId;
}

final class HistoryAllCategoriesSelected extends HistoryCategoryFilterEvent {
  const HistoryAllCategoriesSelected();
}
