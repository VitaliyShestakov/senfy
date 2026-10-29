import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/input_decorations.dart';
import 'category_visuals.dart';
import 'history_category_filter_bloc/history_category_filter_bloc.dart';
import 'home_bloc/home_bloc.dart';
import 'ledger_widgets.dart';

Future<HistoryCategorySelection?> showHistoryCategoryFilter(
  BuildContext context,
) {
  final home = context.read<HomeBloc>();
  return showModalBottomSheet<HistoryCategorySelection>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
    builder: (context) {
      final state = home.state;
      final options = _categoryOptions(state, context.l10n);
      return BlocProvider<HomeBloc>.value(
        value: home,
        child: BlocProvider<HistoryCategoryFilterBloc>(
          create: (_) => HistoryCategoryFilterBloc(
            options: options,
            selectedCategoryIds: state.categoryIds,
          ),
          child: const _HistoryCategoryFilterSheet(),
        ),
      );
    },
  );
}

List<HistoryCategoryOption> _categoryOptions(
  HomeState state,
  AppLocalizations strings,
) => List<HistoryCategoryOption>.unmodifiable(
  state.historyCategories.map(
    (category) => HistoryCategoryOption(
      category: category,
      label: category.label(strings),
    ),
  ),
);

class _HistoryCategoryFilterSheet extends StatefulWidget {
  const _HistoryCategoryFilterSheet();

  @override
  State<_HistoryCategoryFilterSheet> createState() =>
      _HistoryCategoryFilterSheetState();
}

class _HistoryCategoryFilterSheetState
    extends State<_HistoryCategoryFilterSheet> {
  final TextEditingController search = .new();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocListener<HomeBloc, HomeState>(
    listenWhen: (previous, current) =>
        previous.ledger != current.ledger || previous.type != current.type,
    listener: (context, state) => context.read<HistoryCategoryFilterBloc>().add(
      HistoryCategoryOptionsChanged(
        options: _categoryOptions(state, context.l10n),
      ),
    ),
    child: BlocBuilder<HistoryCategoryFilterBloc, HistoryCategoryFilterState>(
      builder: (context, state) {
        final bloc = context.read<HistoryCategoryFilterBloc>();
        final options = state.visibleOptions;
        return Padding(
          padding: .only(bottom: context.viewInsets.bottom),
          child: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Keep the original pixel height, including on safe-area devices.
                final initialSize =
                    (context.screenSize.height * .72 / constraints.maxHeight)
                        .clamp(0.0, 1.0);
                return DraggableScrollableSheet(
                  initialChildSize: initialSize,
                  minChildSize: initialSize,
                  maxChildSize: 1,
                  expand: false,
                  snap: true,
                  shouldCloseOnMinExtent: false,
                  builder: (context, scrollController) => Column(
                    children: [
                      Padding(
                        padding: const .fromLTRB(
                          AppSpacing.xl,
                          AppSpacing.md,
                          AppSpacing.xl,
                          AppSpacing.lg,
                        ),
                        child: Align(
                          alignment: .centerLeft,
                          child: Text(
                            context.l10n.categories,
                            style: context.textTheme.titleLarge,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const .symmetric(horizontal: AppSpacing.lg),
                        child: AppTextField(
                          controller: search,
                          onChanged: (value) =>
                              bloc.add(HistoryCategorySearchChanged(value)),
                          decoration: AppInputDecorations.panel(
                            context,
                            InputDecoration(
                              hintText: context.l10n.searchCategories,
                              prefixIcon: const Icon(Icons.search_rounded),
                              suffixIcon: state.query.isEmpty
                                  ? null
                                  : IconButton(
                                      tooltip: context.l10n.clearSearch,
                                      onPressed: () {
                                        search.clear();
                                        bloc.add(
                                          const HistoryCategorySearchChanged(
                                            '',
                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.close_rounded),
                                    ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const .symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                        child: _CategorySelectionTile(
                          leading: AppTintedIcon(
                            icon: Icons.category_outlined,
                            color: context.colorScheme.primary,
                            size: 40,
                          ),
                          title: context.l10n.allCategories,
                          selected: state.selectedCategoryIds.isEmpty,
                          onTap: () =>
                              bloc.add(const HistoryAllCategoriesSelected()),
                        ),
                      ),
                      const Divider(),
                      Expanded(
                        child: CustomScrollView(
                          controller: scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          keyboardDismissBehavior: .onDrag,
                          slivers: [
                            if (options.isEmpty)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: Center(
                                  child: Padding(
                                    padding: const .all(AppSpacing.lg),
                                    child: AppEmptyState(
                                      icon: Icons.search_off_rounded,
                                      title: context.l10n.noMatchingCategories,
                                      message:
                                          context.l10n.tryAnotherCategoryQuery,
                                    ),
                                  ),
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const .all(AppSpacing.lg),
                                sliver: SliverList.builder(
                                  itemCount: options.length,
                                  itemBuilder: (context, index) {
                                    final option = options[index];
                                    final category = option.category;
                                    final selected = state.selectedCategoryIds
                                        .contains(category.id);
                                    final typeLabel = category.type == .expense
                                        ? context.l10n.expense
                                        : context.l10n.income;
                                    return Padding(
                                      padding: const .only(
                                        bottom: AppSpacing.xs,
                                      ),
                                      child: _CategorySelectionTile(
                                        leading: CategoryAvatar(
                                          category,
                                          size: 40,
                                        ),
                                        title: option.label,
                                        subtitle: category.archived
                                            ? '$typeLabel · ${context.l10n.archived}'
                                            : typeLabel,
                                        selected: selected,
                                        onTap: () => bloc.add(
                                          HistoryCategoryToggled(category.id),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const .all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: .stretch,
                          children: [
                            Text(
                              state.selectedCategoryIds.isEmpty
                                  ? context.l10n.allCategories
                                  : context.l10n.selectedCategoriesCount(
                                      state.selectedCategoryIds.length,
                                    ),
                              style: context.textTheme.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            AppPrimaryButton(
                              onPressed: () => Navigator.pop(
                                context,
                                HistoryCategorySelection(
                                  state.selectedCategoryIds,
                                ),
                              ),
                              child: Text(context.l10n.applyFilters),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    ),
  );
}

class _CategorySelectionTile extends StatelessWidget {
  const _CategorySelectionTile({
    required this.leading,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected
        ? context.colorScheme.primary.withValues(alpha: .08)
        : AppColors.transparent,
    borderRadius: .circular(AppRadii.control),
    clipBehavior: .antiAlias,
    child: ListTile(
      minTileHeight: 56,
      leading: leading,
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      selected: selected,
      onTap: onTap,
      trailing: Checkbox(value: selected, onChanged: (_) => onTap()),
    ),
  );
}
