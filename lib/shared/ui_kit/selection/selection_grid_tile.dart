import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/selection_grid_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/selection/selection_tile.dart';
import 'package:flutter/material.dart';

/// A shared category picker surface for single and multiple selection.
class AppSelectionGridTile extends StatelessWidget {
  const AppSelectionGridTile({
    super.key,
    required this.leading,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.mode = .single,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;
  final AppSelectionMode mode;

  @override
  Widget build(BuildContext context) {
    final detail = subtitle;
    final icon = switch (mode) {
      .single => selected ? Icons.radio_button_checked : Icons.circle_outlined,
      .multiple =>
        selected
            ? Icons.check_box_rounded
            : Icons.check_box_outline_blank_rounded,
    };
    return Semantics(
      label: detail == null ? title : '$title, $detail',
      checked: selected,
      inMutuallyExclusiveGroup: mode == .single,
      onTap: onTap,
      child: Tooltip(
        message: detail == null ? title : '$title · $detail',
        excludeFromSemantics: true,
        child: Material(
          color: AppSelectionGridTokens.backgroundFor(
            context,
            selected: selected,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppRadii.control),
            side: AppSelectionGridTokens.outlineFor(
              context,
              selected: selected,
            ),
          ),
          clipBehavior: .antiAlias,
          child: InkWell(
            onTap: onTap,
            excludeFromSemantics: true,
            child: ExcludeSemantics(
              child: Padding(
                padding: const .all(AppSelectionGridTokens.inset),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      children: [
                        leading,
                        const Spacer(),
                        Icon(
                          icon,
                          size: AppSelectionGridTokens.indicatorSize,
                          color: selected
                              ? context.colorScheme.primary
                              : context.colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSelectionGridTokens.gap),
                    SizedBox(
                      height: AppSelectionGridTokens.labelHeightFor(context),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          title,
                          maxLines: AppSelectionGridTokens.labelLines,
                          overflow: .ellipsis,
                          style: AppSelectionGridTokens.labelFor(context),
                        ),
                      ),
                    ),
                    if (detail != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        detail,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: AppSelectionGridTokens.detailFor(context),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
