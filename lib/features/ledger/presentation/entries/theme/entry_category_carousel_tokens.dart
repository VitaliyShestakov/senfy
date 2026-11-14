import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppEntryCategoryCarouselTokens {
  static const gap = AppSpacing.sm;
  static const inset = AppSpacing.sm;
  static const iconSize = 26.0;
  static const labelSize = 14.0;
  static const labelLineHeight = 1.3;
  static const labelLines = 2;

  static double widthFor(BuildContext context) =>
      100 * math.max(1, context.textScaler.scale(labelSize) / labelSize);

  static double labelHeightFor(BuildContext context) =>
      (context.textScaler.scale(labelSize) * labelLineHeight * labelLines)
          .ceilToDouble() +
      2;

  static double heightFor(BuildContext context) =>
      inset * 2 + iconSize + gap + labelHeightFor(context);

  static TextStyle labelFor(BuildContext context, {required bool enabled}) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: labelSize,
        height: labelLineHeight,
        fontWeight: .w500,
        letterSpacing: 0,
        color: context.colorScheme.onSurface.withValues(
          alpha: enabled ? 1 : .4,
        ),
      );

  static Color backgroundFor(
    BuildContext context, {
    required Color categoryColor,
    required bool selected,
  }) => Color.alphaBlend(
    categoryColor.withValues(
      alpha: MediaQuery.highContrastOf(context)
          ? 0
          : context.isDark
          ? (selected ? .22 : .12)
          : (selected ? .12 : .055),
    ),
    context.colorScheme.surface,
  );

  static BorderSide outlineFor(
    BuildContext context, {
    required Color categoryColor,
    required bool selected,
  }) => BorderSide(
    color: MediaQuery.highContrastOf(context)
        ? context.colorScheme.onSurface
        : categoryColor.withValues(
            alpha: selected ? .9 : (context.isDark ? .5 : .35),
          ),
    width: MediaQuery.highContrastOf(context) ? 2 : (selected ? 1.6 : 1),
  );

  static TextStyle titleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 18,
        fontWeight: .w600,
        letterSpacing: -.2,
      );

  static ButtonStyle allCategoriesStyleFor(BuildContext context) =>
      TextButton.styleFrom(
        foregroundColor: context.colorScheme.primary,
        minimumSize: const Size(0, 44),
        padding: const .all(AppSpacing.sm),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
        splashFactory: InkRipple.splashFactory,
        textStyle: context.textTheme.labelLarge?.copyWith(
          fontSize: 14,
          letterSpacing: 0,
          fontWeight: .w600,
        ),
      );
}
