import 'package:flutter/material.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';
import '../theme/neutral_surface_theme.dart';
import '../theme/preference_dropdown_tokens.dart';
import 'app_widgets.dart';
import 'preference_option.dart';
import 'selection_tile.dart';

/// A searchable page that returns a selection without persisting settings.
class AppPreferenceSelectionScreen<T extends Enum> extends StatefulWidget {
  const AppPreferenceSelectionScreen({
    super.key,
    required this.title,
    required this.currentLabel,
    required this.searchHint,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.selected,
    required this.options,
  });

  final String title;
  final String currentLabel;
  final String searchHint;
  final String emptyTitle;
  final String emptyMessage;
  final T selected;
  final List<AppPreferenceOption<T>> options;

  @override
  State<AppPreferenceSelectionScreen<T>> createState() =>
      _AppPreferenceSelectionScreenState<T>();
}

class _AppPreferenceSelectionScreenState<T extends Enum>
    extends State<AppPreferenceSelectionScreen<T>> {
  final TextEditingController _search = .new();
  bool _returning = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _select(T value) {
    if (_returning) {
      return;
    }
    _returning = true;
    Navigator.pop<T>(context, value);
  }

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: Builder(builder: _buildScreen),
  );

  Widget _buildScreen(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: SafeArea(
      top: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _search,
            builder: (context, value, child) {
              final query = _normalize(value.text);
              final options = List<AppPreferenceOption<T>>.unmodifiable(
                widget.options.where(
                  (option) =>
                      _normalize('${option.title} ${option.searchText}')
                          .contains(query),
                ),
              );
              final current = widget.options.firstWhere(
                (option) => option.value == widget.selected,
              );
              return CustomScrollView(
                keyboardDismissBehavior: .onDrag,
                slivers: [
                  SliverPadding(
                    padding: const .fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.md,
                      AppSpacing.xl,
                      AppSpacing.lg,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          AppCard(
                            padding: const .all(AppSpacing.lg),
                            child: Row(
                              children: [
                                ExcludeSemantics(child: current.leading),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: .start,
                                    children: [
                                      Text(
                                        widget.currentLabel,
                                        style: context.textTheme.bodySmall,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        current.title,
                                        style: context.textTheme.titleMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                ExcludeSemantics(
                                  child: Icon(
                                    Icons.check_circle_rounded,
                                    color: context.colorScheme.primary,
                                    size: AppSizes.icon,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            controller: _search,
                            textInputAction: .search,
                            autocorrect: false,
                            decoration: InputDecoration(
                              hintText: widget.searchHint,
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
                        ],
                      ),
                    ),
                  ),
                  if (options.isEmpty)
                    SliverPadding(
                      padding: const .all(AppSpacing.xl),
                      sliver: SliverToBoxAdapter(
                        child: AppEmptyState(
                          icon: Icons.search_off_rounded,
                          title: widget.emptyTitle,
                          message: widget.emptyMessage,
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const .fromLTRB(
                        AppSpacing.xl,
                        0,
                        AppSpacing.xl,
                        AppSpacing.xxl,
                      ),
                      sliver: SliverList.separated(
                        itemCount: options.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final option = options[index];
                          final selected = option.value == widget.selected;
                          return AppCard(
                            padding: .zero,
                            border: selected
                                ? BorderSide(
                                    color: context.colorScheme.primary
                                        .withValues(alpha: .5),
                                  )
                                : null,
                            child: AppSelectionTile(
                              leading: option.leading,
                              title: option.title,
                              titleStyle:
                                  AppPreferenceDropdownTokens.textStyleFor(
                                    context,
                                  ),
                              selected: selected,
                              borderRadius: const .all(
                                .circular(AppRadii.card),
                              ),
                              onTap: () => _select(option.value),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );

  static String _normalize(String value) =>
      value.toLowerCase().replaceAll(RegExp(r'\s+'), '');
}
