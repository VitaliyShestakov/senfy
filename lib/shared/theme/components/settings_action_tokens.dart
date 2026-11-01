import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

abstract final class AppSettingsActionTokens {
  static const actionLeadingSize = AppSizes.listLeadingSize;

  static const actionRowHeight = 68.0;

  static const actionPadding = EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.md,
  );

  static const actionDividerIndent =
      AppSpacing.lg + actionLeadingSize + AppSpacing.md;

  static TextStyle actionLabelFor(
    BuildContext context, {
    bool accented = false,
  }) => (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
    fontSize: 16,
    fontWeight: .w600,
    letterSpacing: -.1,
    color: accented
        ? context.colorScheme.primary
        : context.colorScheme.onSurface,
  );

  static TextStyle subtitleFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.4,
        color: context.colorScheme.onSurfaceVariant,
      );
}
