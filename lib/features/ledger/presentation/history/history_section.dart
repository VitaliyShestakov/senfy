import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/presentation/entries/entry_editor.dart';
import 'package:cashify/features/ledger/presentation/history/history_category_filter_sheet.dart';
import 'package:cashify/features/ledger/presentation/history/theme/filter_tokens.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/feedback/animated_empty_state.dart';
import 'package:cashify/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:cashify/shared/ui_kit/inputs/app_text_field.dart';
import 'package:cashify/shared/ui_kit/layout/animated_embedded_list.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/selection/app_segmented_control.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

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
    final animationScope = _HistoryAnimationScope(
      period: state.historyPeriod.date,
      yearly: state.historyPeriod.yearly,
      type: state.type,
      query: state.query,
      categoryIds: state.categoryIds,
    );
    final selectedCategories = state.selectedHistoryCategories;
    final categoryLabel = switch (selectedCategories.length) {
      0 => context.l10n.allCategories,
      1 => selectedCategories.single.label(context.l10n),
      _ => context.l10n.categoryFilterCount(selectedCategories.length),
    };
    return Column(
      crossAxisAlignment: .start,
      children: [
        Theme(
          data: AppNeutralSurfaceTheme.build(context.theme),
          child: Semantics(
            container: true,
            label: context.l10n.historyFiltersTitle,
            child: AppCard(
              padding: const .all(AppFilterTokens.inset),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  AppTextField(
                    controller: search,
                    focusNode: _searchFocus,
                    style: AppFilterTokens.labelFor(context),
                    textInputAction: .search,
                    onChanged: (value) => bloc.add(HomeSearchChanged(value)),
                    decoration: InputDecoration(
                      hintText: context.l10n.searchNotes,
                      isDense: true,
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        size: AppFilterTokens.iconSize,
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: AppFilterTokens.minHeight,
                        minHeight: AppFilterTokens.minHeight,
                      ),
                      suffixIconConstraints: const BoxConstraints(
                        minWidth: AppFilterTokens.minHeight,
                        minHeight: AppFilterTokens.minHeight,
                      ),
                      contentPadding: const .symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      suffixIcon: state.query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: context.l10n.clearSearch,
                              onPressed: () {
                                search.clear();
                                bloc.add(const HomeSearchChanged(''));
                              },
                              icon: const Icon(
                                Icons.close_rounded,
                                size: AppFilterTokens.iconSize,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: AppFilterTokens.gap),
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
                  const SizedBox(height: AppFilterTokens.gap),
                  _HistoryFilterActions(
                    label: categoryLabel,
                    selected: state.categoryIds.isNotEmpty,
                    onReset: state.hasHistoryFilters
                        ? () {
                            _searchFocus.unfocus();
                            search.clear();
                            bloc.add(const HomeFiltersResetRequested());
                          }
                        : null,
                    onClear: () => bloc.add(
                      HomeCategoriesFilterSelected(const <String>{}),
                    ),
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
                ],
              ),
            ),
          ),
        ),
        _HistoryResultsHeader(count: state.historyCount),
        AppAnimatedEmptyState(
          key: ValueKey<_HistoryAnimationScope>(animationScope),
          isEmpty: groups.isEmpty,
          emptyChild: AppEmptyState(
            title: context.l10n.nothingHereYet,
            message: context.l10n.tryAnotherPeriodOrFilterOrAdd,
          ),
          child:
              AppAnimatedEmbeddedList<
                MapEntry<String, List<Transaction>>,
                String
              >(
                items: groups.entries,
                itemKey: (group) => group.key,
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
                      padding: .zero,
                      child: AppAnimatedEmbeddedList<Transaction, String>(
                        items: group.value,
                        itemKey: (entry) => entry.id,
                        separatorBuilder: (context, index) => const Divider(
                          indent: AppSpacing.lg * 2 + AppSizes.listLeadingSize,
                          endIndent: AppSpacing.lg,
                        ),
                        itemBuilder: (context, entry) => TransactionTile(
                          entry: entry,
                          ledger: ledger,
                          verticalPadding: AppSpacing.xs,
                          onTap: () =>
                              openEditor(context, ledger, entry: entry),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        ),
      ],
    );
  }
}

/// A filter/period change starts a fresh static view, rather than replaying rows.
class _HistoryAnimationScope {
  const _HistoryAnimationScope({
    required this.period,
    required this.yearly,
    required this.type,
    required this.query,
    required this.categoryIds,
  });

  final DateTime period;
  final bool yearly;
  final EntryType? type;
  final String query;
  final Set<String> categoryIds;

  @override
  bool operator ==(Object other) =>
      other is _HistoryAnimationScope &&
      period == other.period &&
      yearly == other.yearly &&
      type == other.type &&
      query == other.query &&
      setEquals<String>(categoryIds, other.categoryIds);

  @override
  int get hashCode => Object.hash(
    period,
    yearly,
    type,
    query,
    Object.hashAllUnordered(categoryIds),
  );
}

class _HistoryFilterActions extends StatelessWidget {
  const _HistoryFilterActions({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.onClear,
    required this.onReset,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onClear;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) {
    final category = _CategoryFilterButton(
      label: label,
      selected: selected,
      onTap: onTap,
      onClear: onClear,
    );
    final reset = onReset;
    if (reset == null) {
      return category;
    }
    final labelStyle = AppFilterTokens.resetLabelFor(context);
    final measure = TextPainter(
      text: TextSpan(text: context.l10n.resetFilters, style: labelStyle),
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
      maxLines: 1,
    )..layout();
    final resetWidth =
        measure.width +
        AppFilterTokens.iconSize +
        AppSpacing.sm +
        AppSpacing.md * 2 +
        4;
    measure.dispose();
    final resetStyle = OutlinedButton.styleFrom(
      foregroundColor: context.colorScheme.primary,
      backgroundColor: context.colorScheme.surface,
      side: BorderSide(color: context.colorScheme.primary, width: 1.2),
      minimumSize: const Size(0, AppFilterTokens.minHeight),
      padding: const .symmetric(horizontal: AppSpacing.md),
      textStyle: labelStyle,
    );
    final button = OutlinedButton.icon(
      onPressed: reset,
      style: resetStyle,
      icon: const Icon(
        Icons.restart_alt_rounded,
        size: AppFilterTokens.iconSize,
      ),
      label: Text(context.l10n.resetFilters, maxLines: 1, overflow: .ellipsis),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        // Reserve the reset action's width; category names may wrap inside
        // their remaining space but must never move the action to a new row.
        final compactReset =
            constraints.maxWidth <
            AppFilterTokens.minimumCategoryWidth +
                resetWidth +
                AppFilterTokens.gap;
        return Row(
          children: [
            Expanded(child: category),
            const SizedBox(width: AppFilterTokens.gap),
            if (compactReset)
              SizedBox.square(
                dimension: AppFilterTokens.minHeight,
                child: IconButton.outlined(
                  onPressed: reset,
                  tooltip: context.l10n.resetFilters,
                  style: resetStyle,
                  icon: const Icon(
                    Icons.restart_alt_rounded,
                    size: AppFilterTokens.iconSize,
                  ),
                ),
              )
            else
              SizedBox(width: resetWidth, child: button),
          ],
        );
      },
    );
  }
}

class _HistoryResultsHeader extends StatelessWidget {
  const _HistoryResultsHeader({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(
      AppSpacing.xs,
      AppSpacing.xxl,
      AppSpacing.xs,
      AppSpacing.md,
    ),
    child: SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: .spaceBetween,
        crossAxisAlignment: .center,
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.sm,
        children: [
          Semantics(
            header: true,
            child: Text(
              context.l10n.transactions,
              style: AppFilterTokens.resultsTitleFor(context),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.isDark
                  ? AppColors.inputDark
                  : AppColors.inputLight,
              borderRadius: .circular(AppRadii.badge),
            ),
            child: Padding(
              padding: const .symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: Text(
                context.l10n.transactionsFound(count),
                style: AppFilterTokens.resultsCountFor(context),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CategoryFilterButton extends StatelessWidget {
  const _CategoryFilterButton({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.onClear,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Material(
        color: selected ? scheme.surfaceContainerLow : scheme.surface,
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
            constraints: const BoxConstraints(
              minHeight: AppFilterTokens.minHeight,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
              child: Row(
                children: [
                  Icon(
                    Icons.category_outlined,
                    color: selected ? scheme.primary : scheme.onSurfaceVariant,
                    size: AppFilterTokens.iconSize,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Padding(
                      padding: const .symmetric(vertical: AppSpacing.sm),
                      child: Text(
                        label,
                        maxLines: 2,
                        overflow: .ellipsis,
                        style: AppFilterTokens.labelFor(context),
                      ),
                    ),
                  ),
                  if (selected)
                    IconButton(
                      tooltip: context.l10n.clearCategory,
                      onPressed: onClear,
                      alignment: AlignmentDirectional.centerEnd,
                      padding: const EdgeInsetsDirectional.only(
                        end: AppSpacing.md,
                      ),
                      constraints: const BoxConstraints.tightFor(
                        width: AppFilterTokens.minHeight,
                        height: AppFilterTokens.minHeight,
                      ),
                      icon: const Icon(
                        Icons.close_rounded,
                        size: AppFilterTokens.iconSize,
                      ),
                    )
                  else
                    const Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: AppSpacing.sm,
                        end: AppSpacing.md,
                      ),
                      child: Icon(
                        Icons.expand_more_rounded,
                        size: AppFilterTokens.iconSize,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
