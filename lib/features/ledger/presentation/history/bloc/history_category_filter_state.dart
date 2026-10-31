import 'package:cashify/features/ledger/domain/ledger.dart';

final class HistoryCategoryOption {
  const HistoryCategoryOption({required this.category, required this.label});

  final Category category;
  final String label;
}

final class HistoryCategorySelection {
  HistoryCategorySelection(Iterable<String> categoryIds)
    : categoryIds = Set<String>.unmodifiable(categoryIds);

  final Set<String> categoryIds;
}

final class HistoryCategoryFilterState {
  HistoryCategoryFilterState({
    required this.options,
    Set<String> selectedCategoryIds = const {},
    this.query = '',
  }) : selectedCategoryIds = Set<String>.unmodifiable(selectedCategoryIds);

  final List<HistoryCategoryOption> options;
  final Set<String> selectedCategoryIds;
  final String query;

  List<HistoryCategoryOption> get visibleOptions {
    final search = query.trim().toLowerCase();
    return List<HistoryCategoryOption>.unmodifiable(
      options.where((option) => option.label.toLowerCase().contains(search)),
    );
  }

  HistoryCategoryFilterState copyWith({
    List<HistoryCategoryOption>? options,
    Set<String>? selectedCategoryIds,
    String? query,
  }) => .new(
    options: options ?? this.options,
    selectedCategoryIds: selectedCategoryIds ?? this.selectedCategoryIds,
    query: query ?? this.query,
  );
}
