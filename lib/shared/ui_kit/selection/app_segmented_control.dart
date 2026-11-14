import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/glass_control_tokens.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';

class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    this.onSelectionChanged,
  });

  final List<ButtonSegment<T>> segments;
  final Set<T> selected;
  final ValueChanged<Set<T>>? onSelectionChanged;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = segments.indexWhere(
      (segment) => selected.contains(segment.value),
    );
    // Keep the existing contract for per-segment disabled states and selections
    // the single-selection glass control cannot express.
    if (segments.length < 2 ||
        selected.length != 1 ||
        selectedIndex < 0 ||
        segments.any((segment) => !segment.enabled)) {
      return SegmentedButton<T>(
        segments: segments,
        selected: selected,
        onSelectionChanged: onSelectionChanged,
        showSelectedIcon: false,
      );
    }
    final reducedMotion = AppGlassNavigationTokens.reduceMotionFor(context);
    return DefaultTextStyle(
      style: AppGlassControlTokens.labelFor(context),
      maxLines: 1,
      softWrap: false,
      child: IconTheme.merge(
        data: IconThemeData(
          size: AppGlassControlTokens.iconSize,
          color: context.colorScheme.onSurface,
        ),
        child: GlassSegmentedControl(
          key: reducedMotion ? ValueKey(selectedIndex) : null,
          trackColor: AppGlassControlTokens.trackFor(context),
          thumbColor: AppGlassControlTokens.thumbFor(context),
          dropMotion: reducedMotion ? GlassDropMotion.none : null,
          segments: List<Widget>.generate(segments.length, (index) {
            final segment = segments[index];
            final label = Padding(
              padding: const .symmetric(
                horizontal: AppGlassControlTokens.horizontalPadding,
              ),
              child: FittedBox(
                fit: .scaleDown,
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    if (segment.icon case final icon?) ...[
                      icon,
                      const SizedBox(width: AppGlassControlTokens.labelGap),
                    ],
                    ?segment.label,
                  ],
                ),
              ),
            );
            final tooltip = segment.tooltip;
            return tooltip == null
                ? label
                : Tooltip(message: tooltip, child: label);
          }, growable: false),
          selectedIndex: selectedIndex,
          onSelected: onSelectionChanged == null
              ? null
              : (index) => onSelectionChanged!(<T>{segments[index].value}),
        ),
      ),
    );
  }
}
