import 'package:cashify/features/ledger/presentation/entries/bloc/entry_bloc.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/selection_grid_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:cashify/shared/ui_kit/inputs/app_text_field.dart';
import 'package:cashify/shared/ui_kit/layout/sheet_header.dart';
import 'package:cashify/shared/ui_kit/selection/selection_grid_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Selects a category without changing the transaction draft until confirmed.
class EntryCategorySelectionSheet extends StatefulWidget {
  const EntryCategorySelectionSheet({super.key});

  @override
  State<EntryCategorySelectionSheet> createState() =>
      _EntryCategorySelectionSheetState();
}

class _EntryCategorySelectionSheetState
    extends State<EntryCategorySelectionSheet> {
  final TextEditingController _search = .new();
  bool _returning = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _select(String id) {
    if (!_returning) {
      _returning = true;
      Navigator.pop<String>(context, id);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colorScheme.surface,
    body: SafeArea(
      top: false,
      child: Column(
        children: [
          AppSheetHeader(
            title: context.l10n.categories,
            onClose: () => Navigator.pop(context),
          ),
          Padding(
            padding: const .fromLTRB(
              AppSpacing.xxl,
              0,
              AppSpacing.xxl,
              AppSpacing.lg,
            ),
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _search,
              builder: (context, value, child) => AppTextField(
                controller: _search,
                autocorrect: false,
                textInputAction: .search,
                decoration: InputDecoration(
                  hintText: context.l10n.searchCategories,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: value.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: context.l10n.clearSearch,
                          onPressed: _search.clear,
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<EntryBloc, EntryState>(
              builder: (context, state) =>
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _search,
                    builder: (context, value, child) {
                      final query = value.text.trim().toLowerCase();
                      final options = state.categories
                          .where(
                            (category) => category
                                .label(context.l10n)
                                .toLowerCase()
                                .contains(query),
                          )
                          .toList(growable: false);
                      if (options.isEmpty) {
                        return SingleChildScrollView(
                          padding: const .all(AppSpacing.xxl),
                          child: AppEmptyState(
                            icon: Icons.search_off_rounded,
                            title: state.categories.isEmpty
                                ? context.l10n.noAvailableCategories
                                : context.l10n.noMatchingCategories,
                            message: state.categories.isEmpty
                                ? context.l10n.manageCategoriesHint
                                : context.l10n.tryAnotherCategoryQuery,
                          ),
                        );
                      }
                      return LayoutBuilder(
                        builder: (context, constraints) => GridView.builder(
                          padding: AppSelectionGridTokens.contentPadding,
                          keyboardDismissBehavior: .onDrag,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                    AppSelectionGridTokens.columnsFor(
                                      context,
                                      constraints.maxWidth -
                                          AppSelectionGridTokens
                                              .contentPadding
                                              .horizontal,
                                    ),
                                mainAxisExtent:
                                    AppSelectionGridTokens.extentFor(context),
                                mainAxisSpacing: AppSelectionGridTokens.gap,
                                crossAxisSpacing: AppSelectionGridTokens.gap,
                              ),
                          itemCount: options.length,
                          itemBuilder: (context, index) {
                            final category = options[index];
                            return AppSelectionGridTile(
                              key: ValueKey<String>(category.id),
                              leading: CategoryAvatar(
                                category,
                                size: AppSelectionGridTokens.avatarSize,
                                iconSize: AppSelectionGridTokens.iconSize,
                              ),
                              title: category.label(context.l10n),
                              selected: category.id == state.categoryId,
                              onTap: () => _select(category.id),
                            );
                          },
                        ),
                      );
                    },
                  ),
            ),
          ),
        ],
      ),
    ),
  );
}
