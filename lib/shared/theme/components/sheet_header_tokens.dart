import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppSheetHeaderTokens {
  static const actionSize = 48.0;
  static const titleSize = 24.0;
  static const titleHeight = 1.2;
  static const BorderRadius borderRadius = .vertical(top: .circular(28));
  static const EdgeInsets padding = .fromLTRB(
    AppSpacing.xxl,
    AppSpacing.xxl,
    AppSpacing.xxl,
    AppSpacing.xl,
  );

  static double estimatedHeightFor(BuildContext context) =>
      math.max(
        actionSize,
        context.textScaler.scale(titleSize) * titleHeight * 2,
      ) +
      padding.vertical;

  static TextStyle titleFor(BuildContext context) =>
      (context.textTheme.titleLarge ?? const TextStyle()).copyWith(
        fontSize: titleSize,
        fontWeight: .w600,
        height: titleHeight,
        letterSpacing: -.3,
        color: context.colorScheme.onSurface,
      );

  static ButtonStyle closeStyleFor(BuildContext context) =>
      IconButton.styleFrom(
        minimumSize: const .square(actionSize),
        backgroundColor: context.colorScheme.surfaceContainerLow,
        foregroundColor: context.colorScheme.onSurfaceVariant,
        overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
        side: BorderSide(color: context.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
      );
}
