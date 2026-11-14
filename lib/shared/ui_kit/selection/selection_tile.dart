import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

enum AppSelectionMode { single, multiple }

/// One accessible tap target, with a neutral fill and a branded checkmark.
class AppSelectionTile extends StatelessWidget {
  const AppSelectionTile({
    super.key,
    required this.leading,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.titleStyle,
    this.mode = .single,
    this.borderRadius = BorderRadius.zero,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final TextStyle? titleStyle;
  final bool selected;
  final VoidCallback onTap;
  final AppSelectionMode mode;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final detail = subtitle;
    final icon = switch (mode) {
      .single => selected ? Icons.check_circle_rounded : Icons.circle_outlined,
      .multiple =>
        selected
            ? Icons.check_box_rounded
            : Icons.check_box_outline_blank_rounded,
    };
    return MergeSemantics(
      child: Semantics(
        checked: selected,
        inMutuallyExclusiveGroup: mode == .single,
        child: Material(
          color: selected ? scheme.surfaceContainerLow : scheme.surface,
          borderRadius: borderRadius,
          clipBehavior: .antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSizes.listItemHeight,
              ),
              child: Padding(
                padding: const .symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                child: Row(
                  children: [
                    ExcludeSemantics(child: leading),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        mainAxisSize: .min,
                        children: [
                          Text(
                            title,
                            style: (titleStyle ?? context.textTheme.bodyLarge)
                                ?.copyWith(
                                  fontWeight: selected ? .w600 : .w500,
                                ),
                          ),
                          if (detail != null) ...[
                            const SizedBox(height: AppSpacing.xs),
                            Text(detail, style: context.textTheme.bodySmall),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    ExcludeSemantics(
                      child: Icon(
                        icon,
                        size: 22,
                        color: selected
                            ? scheme.primary
                            : scheme.onSurfaceVariant,
                      ),
                    ),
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
