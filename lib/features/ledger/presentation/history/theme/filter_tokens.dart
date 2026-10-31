import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

abstract final class AppFilterTokens {
  static const minHeight = 44.0;
  static const minimumCategoryWidth = 160.0;
  static const iconSize = 18.0;
  static const fontSize = 14.0;
  static const inset = AppSpacing.md;
  static const gap = AppSpacing.sm;

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: fontSize,
        height: 1.3,
        fontWeight: .w500,
      );

  static TextStyle resetLabelFor(BuildContext context) =>
      labelFor(context).copyWith(fontWeight: .w600);

  static TextStyle resultsTitleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 20,
        height: 1.25,
        fontWeight: .w700,
        color: context.colorScheme.onSurface,
      );

  static TextStyle resultsCountFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: .w600,
        color: context.colorScheme.onSurfaceVariant,
      );
}
