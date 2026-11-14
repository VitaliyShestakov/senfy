import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppEntryMetadataTokens {
  static const minHeight = 56.0;
  static const iconSize = 24.0;
  static const labelSize = 14.0;
  static const labelHeight = 1.3;
  static const plusSize = 12.0;
  static const plusBackgroundSize = 14.0;
  static const dividerInset = AppSpacing.md;
  static const EdgeInsets padding = .symmetric(horizontal: AppSpacing.md);
  static const BorderRadius radius = .all(.circular(AppRadii.card));

  static double heightFor(BuildContext context) => math.max(
    minHeight,
    context.textScaler.scale(labelSize) * labelHeight + AppSpacing.xxl,
  );

  static TextStyle labelFor(
    BuildContext context, {
    required bool enabled,
    required bool isDate,
    bool placeholder = false,
  }) => (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
    fontSize: labelSize,
    height: labelHeight,
    letterSpacing: 0,
    fontWeight: isDate ? .w600 : .w500,
    color: !enabled || placeholder
        ? context.colorScheme.onSurfaceVariant
        : context.colorScheme.onSurface,
  );
}
