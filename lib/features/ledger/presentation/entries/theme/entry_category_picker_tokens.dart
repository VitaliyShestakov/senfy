import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';

abstract final class AppEntryCategoryPickerTokens {
  static const maxColumns = 3;
  static const minTileWidth = 98.0;
  static const maxVisibleRows = 2;
  static const scrollGutter = 8.0;
  static const gap = 6.0;
  static const inset = 6.0;
  static const iconSize = 22.0;
  static const avatarSize = 28.0;
  static const labelSize = 14.0;
  static const labelHeight = 1.3;
  static const minLabelLines = 2;
  static const maxLabelLines = 2;
  static const checkSize = 14.0;
  static const checkIconSize = 10.0;

  static TextStyle labelStyleFor(
    BuildContext context, {
    required bool enabled,
  }) => (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
    fontSize: labelSize,
    fontWeight: .w600,
    letterSpacing: 0,
    height: labelHeight,
    color: context.colorScheme.onSurface.withValues(alpha: enabled ? 1 : .5),
  );

  static Color backgroundFor(BuildContext context, {required bool selected}) =>
      selected
      ? Color.alphaBlend(
          context.colorScheme.primary.withValues(alpha: .06),
          context.colorScheme.surface,
        )
      : context.colorScheme.surfaceContainerLow;

  static BorderSide outlineFor(
    BuildContext context, {
    required bool selected,
  }) => BorderSide(
    color: selected
        ? context.colorScheme.primary
        : context.colorScheme.outlineVariant,
    width: selected || MediaQuery.highContrastOf(context) ? 1.5 : 1,
  );

  static Color avatarBackgroundFor(BuildContext context, Color color) =>
      color.withValues(alpha: context.isDark ? .18 : .1);
}
