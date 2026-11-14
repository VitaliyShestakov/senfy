import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppSelectionGridTokens {
  static const gap = AppSpacing.md;
  static const inset = AppSpacing.md;
  static const avatarSize = 44.0;
  static const iconSize = 28.0;
  static const indicatorSize = 22.0;
  static const labelSize = 16.0;
  static const labelHeight = 1.25;
  static const labelLines = 2;
  static const detailSize = 12.0;
  static const detailHeight = 1.25;
  static const minColumnWidth = 132.0;
  static const selectionCountSize = 14.0;
  static const applyMaxWidthFraction = .56;
  static const contentPadding = EdgeInsets.fromLTRB(
    AppSpacing.xxl,
    0,
    AppSpacing.xxl,
    AppSpacing.xxl,
  );

  static int columnsFor(BuildContext context, double width) =>
      width < minColumnWidth * 2 + gap ||
          context.textScaler.scale(labelSize) / labelSize > 1.6
      ? 1
      : 2;

  static double labelHeightFor(BuildContext context) =>
      context.textScaler.scale(labelSize) * labelHeight * labelLines;

  static double extentFor(BuildContext context, {bool withSubtitle = false}) =>
      inset * 2 +
      avatarSize +
      gap +
      labelHeightFor(context) +
      (withSubtitle
          ? AppSpacing.xs + context.textScaler.scale(detailSize) * detailHeight
          : 0);

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontSize: labelSize,
        fontWeight: .w600,
        height: labelHeight,
        letterSpacing: 0,
        color: context.colorScheme.onSurface,
      );

  static TextStyle detailFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: detailSize,
        height: detailHeight,
        letterSpacing: 0,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle selectionCountFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontSize: selectionCountSize,
        fontWeight: .w500,
        height: 1.3,
        color: context.colorScheme.onSurface,
      );

  static Color backgroundFor(BuildContext context, {required bool selected}) =>
      selected
      ? Color.alphaBlend(
          context.colorScheme.primary.withValues(
            alpha: context.isDark ? .12 : .04,
          ),
          context.colorScheme.surface,
        )
      : context.colorScheme.surface;

  static BorderSide outlineFor(
    BuildContext context, {
    required bool selected,
  }) => BorderSide(
    color: selected
        ? context.colorScheme.primary
        : context.colorScheme.outlineVariant,
    width: MediaQuery.highContrastOf(context)
        ? 2
        : selected
        ? 1.5
        : 1,
  );

  static ButtonStyle applyStyleFor(BuildContext context) =>
      FilledButton.styleFrom(
        foregroundColor: context.colorScheme.onPrimary,
        backgroundColor: context.colorScheme.primary,
        padding: const .all(AppSpacing.lg),
        textStyle: labelFor(context),
      );
}
