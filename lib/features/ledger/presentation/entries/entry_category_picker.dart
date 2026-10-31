import 'dart:math' as math;

import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/presentation/entries/theme/entry_category_picker_tokens.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

class EntryCategoryPicker extends StatefulWidget {
  const EntryCategoryPicker({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.enabled,
    required this.onSelected,
  });

  final List<Category> categories;
  final String? selectedId;
  final bool enabled;
  final ValueChanged<String> onSelected;

  @override
  State<EntryCategoryPicker> createState() => _EntryCategoryPickerState();
}

class _EntryCategoryPickerState extends State<EntryCategoryPicker> {
  final ScrollController _scroll = .new(keepScrollOffset: false);
  (int, int, double)? _selectionLayout;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final availableWidth = math.max(
        1.0,
        constraints.maxWidth - AppEntryCategoryPickerTokens.scrollGutter,
      );
      final textScale =
          context.textScaler.scale(AppEntryCategoryPickerTokens.labelSize) /
          AppEntryCategoryPickerTokens.labelSize;
      final columns = math.max(
        1,
        math.min(
          AppEntryCategoryPickerTokens.maxColumns,
          ((availableWidth + AppEntryCategoryPickerTokens.gap) /
                  (AppEntryCategoryPickerTokens.minTileWidth * textScale +
                      AppEntryCategoryPickerTokens.gap))
              .floor(),
        ),
      );
      final width =
          (availableWidth - (columns - 1) * AppEntryCategoryPickerTokens.gap) /
          columns;
      final style = AppEntryCategoryPickerTokens.labelStyleFor(
        context,
        enabled: widget.enabled,
      );
      final labelHeight = _labelHeight(context, width, style);
      final tileHeight =
          AppEntryCategoryPickerTokens.inset * 2 +
          AppEntryCategoryPickerTokens.avatarSize +
          AppEntryCategoryPickerTokens.gap +
          labelHeight;
      final rows = (widget.categories.length / columns).ceil();
      final visibleRows = math.min(
        rows,
        AppEntryCategoryPickerTokens.maxVisibleRows,
      );
      final scrollable = rows > visibleRows;
      final selectedIndex = widget.categories.indexWhere(
        (category) => category.id == widget.selectedId,
      );
      final selectionLayout = (selectedIndex, columns, tileHeight);
      if (_selectionLayout != selectionLayout) {
        _selectionLayout = selectionLayout;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _selectionLayout == selectionLayout) {
            _revealSelection(selectedIndex, columns, tileHeight);
          }
        });
      }
      return SizedBox(
        height: visibleRows == 0
            ? 0
            : visibleRows * tileHeight +
                  (visibleRows - 1) * AppEntryCategoryPickerTokens.gap,
        child: Scrollbar(
          controller: _scroll,
          thumbVisibility: scrollable,
          child: GridView.builder(
            controller: _scroll,
            primary: false,
            padding: const EdgeInsetsDirectional.only(
              end: AppEntryCategoryPickerTokens.scrollGutter,
            ),
            physics: scrollable
                ? const ClampingScrollPhysics()
                : const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: AppEntryCategoryPickerTokens.gap,
              mainAxisSpacing: AppEntryCategoryPickerTokens.gap,
              mainAxisExtent: tileHeight,
            ),
            itemCount: widget.categories.length,
            itemBuilder: (context, index) {
              final category = widget.categories[index];
              return _CategoryTile(
                key: ValueKey<String>(category.id),
                category: category,
                label: category.label(context.l10n),
                labelStyle: style,
                labelHeight: labelHeight,
                selected: category.id == widget.selectedId,
                enabled: widget.enabled,
                onTap: () => widget.onSelected(category.id),
              );
            },
          ),
        ),
      );
    },
  );

  void _revealSelection(int index, int columns, double tileHeight) {
    if (!_scroll.hasClients) {
      return;
    }
    final position = _scroll.position;
    if (!position.hasContentDimensions) {
      return;
    }
    if (index < 0) {
      _scroll.jumpTo(0);
      return;
    }
    final rowTop =
        (index ~/ columns) * (tileHeight + AppEntryCategoryPickerTokens.gap);
    final rowBottom = rowTop + tileHeight;
    final target = rowTop < position.pixels
        ? rowTop
        : rowBottom > position.pixels + position.viewportDimension
        ? rowBottom - position.viewportDimension
        : position.pixels;
    _scroll.jumpTo(target.clamp(0.0, position.maxScrollExtent));
  }

  double _labelHeight(BuildContext context, double width, TextStyle style) {
    var height =
        context.textScaler.scale(AppEntryCategoryPickerTokens.labelSize) *
        AppEntryCategoryPickerTokens.labelHeight *
        AppEntryCategoryPickerTokens.minLabelLines;
    // Custom names and other writing systems share the same measured text area.
    for (final category in widget.categories) {
      final painter =
          TextPainter(
            text: TextSpan(text: category.label(context.l10n), style: style),
            textDirection: Directionality.of(context),
            textScaler: context.textScaler,
            locale: context.locale,
            maxLines: AppEntryCategoryPickerTokens.maxLabelLines,
            ellipsis: '\u2026',
          )..layout(
            maxWidth: math.max(
              1,
              width - AppEntryCategoryPickerTokens.inset * 2,
            ),
          );
      height = math.max(height, painter.height);
      painter.dispose();
    }
    return height.ceilToDouble();
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    super.key,
    required this.category,
    required this.label,
    required this.labelStyle,
    required this.labelHeight,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final Category category;
  final String label;
  final TextStyle labelStyle;
  final double labelHeight;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Color(category.color);
    return Semantics(
      label: label,
      button: true,
      enabled: enabled,
      selected: selected,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Material(
          color: AppEntryCategoryPickerTokens.backgroundFor(
            context,
            selected: selected,
          ),
          clipBehavior: .antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppRadii.control),
            side: AppEntryCategoryPickerTokens.outlineFor(
              context,
              selected: selected,
            ),
          ),
          child: InkWell(
            onTap: enabled ? onTap : null,
            child: ExcludeSemantics(
              child: Stack(
                children: [
                  Padding(
                    padding: const .all(AppEntryCategoryPickerTokens.inset),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Center(
                          child: Container(
                            width: AppEntryCategoryPickerTokens.avatarSize,
                            height: AppEntryCategoryPickerTokens.avatarSize,
                            decoration: BoxDecoration(
                              color:
                                  AppEntryCategoryPickerTokens.avatarBackgroundFor(
                                    context,
                                    color,
                                  ),
                              borderRadius: .circular(AppRadii.control),
                            ),
                            child: Icon(
                              categoryIcons[category.icon],
                              color: color,
                              size: AppEntryCategoryPickerTokens.iconSize,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: AppEntryCategoryPickerTokens.gap,
                        ),
                        SizedBox(
                          height: labelHeight,
                          child: Text(
                            label,
                            textAlign: .center,
                            maxLines:
                                AppEntryCategoryPickerTokens.maxLabelLines,
                            overflow: .ellipsis,
                            style: labelStyle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selected)
                    PositionedDirectional(
                      top: AppSpacing.sm,
                      end: AppSpacing.sm,
                      child: Container(
                        width: AppEntryCategoryPickerTokens.checkSize,
                        height: AppEntryCategoryPickerTokens.checkSize,
                        decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          shape: .circle,
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          size: AppEntryCategoryPickerTokens.checkIconSize,
                          color: context.colorScheme.onPrimary,
                        ),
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
