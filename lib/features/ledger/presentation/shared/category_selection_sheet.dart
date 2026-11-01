import 'package:cashify/features/ledger/domain/ledger.dart';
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

/// Shared category selection with search; callers apply the returned ID.
class CategorySelectionSheet extends StatefulWidget {
  const CategorySelectionSheet({
    super.key,
    required this.categories,
    required this.selectedId,
  });

  final List<Category> categories;
  final String? selectedId;

  @override
  State<CategorySelectionSheet> createState() => _CategorySelectionSheetState();
}

class _CategorySelectionSheetState extends State<CategorySelectionSheet> {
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
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _search,
              builder: (context, value, child) {
                final query = value.text.trim().toLowerCase();
                final options = widget.categories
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
                      title: widget.categories.isEmpty
                          ? context.l10n.noAvailableCategories
                          : context.l10n.noMatchingCategories,
                      message: widget.categories.isEmpty
                          ? context.l10n.manageCategoriesHint
                          : context.l10n.tryAnotherCategoryQuery,
                    ),
                  );
                }
                return LayoutBuilder(
                  builder: (context, constraints) => GridView.builder(
                    padding: AppSelectionGridTokens.contentPadding,
                    keyboardDismissBehavior: .onDrag,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: AppSelectionGridTokens.columnsFor(
                        context,
                        constraints.maxWidth -
                            AppSelectionGridTokens.contentPadding.horizontal,
                      ),
                      mainAxisExtent: AppSelectionGridTokens.extentFor(context),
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
                        selected: category.id == widget.selectedId,
                        onTap: () => _select(category.id),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
