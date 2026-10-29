import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/entry_category_carousel_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../domain/ledger.dart';
import 'category_visuals.dart';

class EntryCategoryCarousel extends StatefulWidget {
  const EntryCategoryCarousel({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.enabled,
    required this.onSelected,
    required this.onAllCategories,
  });

  final List<Category> categories;
  final String? selectedId;
  final bool enabled;
  final ValueChanged<String> onSelected;
  final VoidCallback onAllCategories;

  @override
  State<EntryCategoryCarousel> createState() => _EntryCategoryCarouselState();
}

class _EntryCategoryCarouselState extends State<EntryCategoryCarousel> {
  final ScrollController _scroll = .new(keepScrollOffset: false);
  (int, double, double, TextDirection)? _selectionLayout;

  @override
  void didUpdateWidget(EntryCategoryCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(
      oldWidget.categories
          .map((category) => category.id)
          .toList(growable: false),
      widget.categories.map((category) => category.id).toList(growable: false),
    )) {
      _selectionLayout = null;
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      Wrap(
        alignment: .spaceBetween,
        crossAxisAlignment: .center,
        spacing: AppSpacing.md,
        children: [
          Semantics(
            header: true,
            child: Text(
              context.l10n.category,
              style: AppEntryCategoryCarouselTokens.titleFor(context),
            ),
          ),
          AppTextButton(
            onPressed: widget.enabled ? widget.onAllCategories : null,
            style: AppEntryCategoryCarouselTokens.allCategoriesStyleFor(
              context,
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                Flexible(child: Text(context.l10n.allCategories)),
                const SizedBox(width: AppSpacing.xs),
                const Icon(Icons.chevron_right_rounded, size: 20),
              ],
            ),
          ),
        ],
      ),
      if (widget.categories.isEmpty)
        Padding(
          padding: const .symmetric(vertical: AppSpacing.md),
          child: Text(
            context.l10n.noAvailableCategories,
            style: context.textTheme.bodyMedium,
          ),
        )
      else
        LayoutBuilder(
          builder: (context, constraints) {
            final width = AppEntryCategoryCarouselTokens.widthFor(context);
            final selectedIndex = widget.categories.indexWhere(
              (category) => category.id == widget.selectedId,
            );
            final layout = (
              selectedIndex,
              width,
              constraints.maxWidth,
              Directionality.of(context),
            );
            if (_selectionLayout != layout) {
              _selectionLayout = layout;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted && _selectionLayout == layout) {
                  _revealSelection(selectedIndex, width);
                }
              });
            }
            return SizedBox(
              height: AppEntryCategoryCarouselTokens.heightFor(context),
              child: ListView.separated(
                controller: _scroll,
                primary: false,
                padding: .zero,
                scrollDirection: .horizontal,
                itemCount: widget.categories.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: AppEntryCategoryCarouselTokens.gap),
                itemBuilder: (context, index) {
                  final category = widget.categories[index];
                  return SizedBox(
                    width: width,
                    child: _CategoryCard(
                      key: ValueKey<String>(category.id),
                      category: category,
                      selected: category.id == widget.selectedId,
                      enabled: widget.enabled,
                      onTap: () => widget.onSelected(category.id),
                    ),
                  );
                },
              ),
            );
          },
        ),
    ],
  );

  void _revealSelection(int index, double width) {
    if (!_scroll.hasClients || !_scroll.position.hasContentDimensions) {
      return;
    }
    final position = _scroll.position;
    final start = index < 0
        ? 0.0
        : index * (width + AppEntryCategoryCarouselTokens.gap);
    final end = start + width;
    final target = index < 0 || start < position.pixels
        ? start
        : end > position.pixels + position.viewportDimension
        ? end - position.viewportDimension
        : position.pixels;
    final offset = target.clamp(0.0, position.maxScrollExtent);
    if ((offset - position.pixels).abs() > .5) {
      _scroll.jumpTo(offset);
    }
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    super.key,
    required this.category,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final Category category;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = category.label(context.l10n);
    final color = Color(category.color);
    return Semantics(
      label: label,
      selected: selected,
      button: true,
      enabled: enabled,
      onTap: enabled ? onTap : null,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Material(
          color: AppEntryCategoryCarouselTokens.backgroundFor(
            context,
            categoryColor: color,
            selected: selected,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppRadii.control),
            side: AppEntryCategoryCarouselTokens.outlineFor(
              context,
              categoryColor: color,
              selected: selected,
            ),
          ),
          clipBehavior: .antiAlias,
          child: InkWell(
            excludeFromSemantics: true,
            onTap: enabled ? onTap : null,
            child: ExcludeSemantics(
              child: Stack(
                fit: .expand,
                children: [
                  Padding(
                    padding: const .all(AppEntryCategoryCarouselTokens.inset),
                    child: Column(
                      children: [
                        Icon(
                          categoryIcons[category.icon],
                          size: AppEntryCategoryCarouselTokens.iconSize,
                          color: color.withValues(alpha: enabled ? 1 : .4),
                        ),
                        const SizedBox(
                          height: AppEntryCategoryCarouselTokens.gap,
                        ),
                        SizedBox(
                          height: AppEntryCategoryCarouselTokens.labelHeightFor(
                            context,
                          ),
                          child: Text(
                            label,
                            maxLines: AppEntryCategoryCarouselTokens.labelLines,
                            overflow: .ellipsis,
                            textAlign: .center,
                            style: AppEntryCategoryCarouselTokens.labelFor(
                              context,
                              enabled: enabled,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selected)
                    PositionedDirectional(
                      top: AppSpacing.xs,
                      end: AppSpacing.xs,
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: AppEntryCategoryCarouselTokens.labelSize,
                        color: context.colorScheme.onSurface,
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
