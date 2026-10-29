import 'package:cashify/shared/ui_kit/embedded_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../domain/ledger.dart';
import 'category_visuals.dart';
import 'entry_editor.dart';
import 'history_category_filter_sheet.dart';
import 'home_bloc/home_bloc.dart';
import 'ledger_widgets.dart';

class HistorySection extends StatefulWidget {
  const HistorySection({super.key, required this.state, required this.search});

  final HomeState state;
  final TextEditingController search;

  @override
  State<HistorySection> createState() => _HistorySectionState();
}

class _HistorySectionState extends State<HistorySection> {
  final FocusNode _searchFocus = .new();

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final search = widget.search;
    final bloc = context.read<HomeBloc>();
    final ledger = state.ledger;
    final groups = state.history;
    final selectedCategories = state.selectedHistoryCategories;
    final categoryLabel = switch (selectedCategories.length) {
      0 => context.l10n.allCategories,
      1 => selectedCategories.single.label(context.l10n),
      _ => context.l10n.selectedCategoriesCount(selectedCategories.length),
    };
    return Column(
      crossAxisAlignment: .start,
      children: [
        AppCard(
          padding: const .fromLTRB(
            AppSpacing.md,
            AppSpacing.xxl,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: Column(
            children: [
              AppTextField(
                controller: search,
                focusNode: _searchFocus,
                onChanged: (value) => bloc.add(HomeSearchChanged(value)),
                decoration: InputDecoration(
                  label: AppFloatingFieldLabel(
                    text: context.l10n.searchNotes,
                    controller: search,
                    focusNode: _searchFocus,
                  ),
                  floatingLabelBehavior: .auto,
                  prefixIcon: const Icon(Icons.search_rounded),
                  contentPadding: const .symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.md,
                  ),
                  suffixIcon: state.query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: context.l10n.clearSearch,
                          onPressed: () {
                            search.clear();
                            bloc.add(const HomeSearchChanged(''));
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: AppSegmentedControl<EntryType?>(
                  segments: [
                    ButtonSegment<EntryType?>(
                      value: null,
                      label: Text(context.l10n.all),
                    ),
                    ButtonSegment<EntryType?>(
                      value: .expense,
                      label: Text(context.l10n.expenses),
                    ),
                    ButtonSegment<EntryType?>(
                      value: .income,
                      label: Text(context.l10n.income),
                    ),
                  ],
                  selected: <EntryType?>{state.type},
                  onSelectionChanged: (selection) =>
                      bloc.add(HomeTypeFilterSelected(selection.first)),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: _CategoryFilterButton(
                      label: categoryLabel,
                      selected: state.categoryIds.isNotEmpty,
                      onTap: () async {
                        final selection = await showHistoryCategoryFilter(
                          context,
                        );
                        if (selection != null && context.mounted) {
                          bloc.add(
                            HomeCategoriesFilterSelected(selection.categoryIds),
                          );
                        }
                      },
                    ),
                  ),
                  if (state.categoryIds.isNotEmpty)
                    IconButton(
                      tooltip: context.l10n.clearCategory,
                      onPressed: () => bloc.add(
                        HomeCategoriesFilterSelected(const <String>{}),
                      ),
                      icon: const Icon(Icons.close_rounded),
                    ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const .only(
            left: AppSpacing.xs,
            top: AppSpacing.sm,
            bottom: AppSpacing.xs,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.transactionsFound(state.historyCount),
                  style: context.textTheme.bodySmall,
                ),
              ),
              if (state.hasHistoryFilters)
                AppTextButton(
                  onPressed: () {
                    search.clear();
                    bloc.add(const HomeFiltersResetRequested());
                  },
                  child: Text(context.l10n.resetFilters),
                ),
            ],
          ),
        ),
        if (groups.isEmpty)
          AppEmptyState(
            title: context.l10n.nothingHereYet,
            message: context.l10n.tryAnotherPeriodOrFilterOrAdd,
          ),
        AppEmbeddedList(
          items: groups.entries,
          itemBuilder: (context, group) => Column(
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const .fromLTRB(4, 12, 4, 8),
                child: Text(
                  DateFormat.yMMMd(context.localeName)
                      .format(parseDate(group.key)),
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: .w600,
                  ),
                ),
              ),
              AppCard(
                padding: const .symmetric(horizontal: AppSpacing.md),
                child: AppEmbeddedList<Transaction>(
                  items: group.value,
                  separatorBuilder: (context, index) =>
                      const Divider(indent: 52),
                  itemBuilder: (context, entry) => TransactionTile(
                    entry: entry,
                    ledger: ledger,
                    compact: true,
                    onTap: () => openEditor(context, ledger, entry: entry),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryFilterButton extends StatelessWidget {
  const _CategoryFilterButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Material(
      color: selected
          ? scheme.primary.withValues(alpha: .08)
          : scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppRadii.control),
        side: BorderSide(
          color: selected ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(Icons.category_outlined, color: scheme.primary, size: 20),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(label, maxLines: 2, overflow: .ellipsis)),
                const SizedBox(width: AppSpacing.sm),
                const Icon(Icons.expand_more_rounded, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
