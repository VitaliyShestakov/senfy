import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../extensions/build_context_extensions.dart';
import 'app_tokens.dart';
import 'app_typography.dart';
import 'sheet_header_tokens.dart';

abstract final class AppEntryEditorTokens {
  static const keypadGap = 8.0;
  static const noteMaxLength = 500;
  static const amountFontSize = 44.0;
  static const amountLineHeight = 1.15;
  static const menuItemHeight = 52.0;
  static const BoxConstraints menuConstraints = .new(
    minWidth: 220,
    maxWidth: 320,
  );
  static const EdgeInsets menuItemPadding = .symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.md,
  );
  static const Offset menuOffset = .new(0, AppSpacing.sm);

  static ButtonStyle menuButtonFor(BuildContext context) =>
      IconButton.styleFrom(
        minimumSize: const .square(AppSheetHeaderTokens.actionSize),
        backgroundColor: context.colorScheme.surfaceContainerLow,
        foregroundColor: context.colorScheme.onSurface,
        overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
      );

  static ShapeBorder menuShapeFor(BuildContext context) =>
      RoundedRectangleBorder(
        borderRadius: .circular(AppRadii.control),
        side: BorderSide(color: context.colorScheme.outlineVariant),
      );

  static TextStyle menuLabelFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: .w500,
        letterSpacing: 0,
        color: context.colorScheme.error,
      );

  static double amountHeightFor(BuildContext context) =>
      context.textScaler.scale(amountFontSize) * amountLineHeight +
      AppSpacing.xs;

  static bool scrollEntireFormFor(BuildContext context, double height) {
    final header = AppSheetHeaderTokens.estimatedHeightFor(context);
    final keypad =
        keyHeightFor(context, height) * 4 + keypadGap * 3 + AppSpacing.sm * 2;
    return height < header + keypad + 160;
  }

  static double keyHeightFor(BuildContext context, double availableHeight) =>
      math.max(
        (availableHeight * .068).clamp(44.0, 56.0),
        context.textScaler.scale(26) * 1.2 + 12,
      );

  static TextStyle amountFor(BuildContext context) =>
      (context.textTheme.headlineLarge ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: amountFontSize,
        fontWeight: .w700,
        height: amountLineHeight,
        letterSpacing: -1,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurface,
      );

  static TextStyle keyLabelFor(BuildContext context, {required bool enabled}) =>
      (context.textTheme.headlineSmall ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: 26,
        fontWeight: .w600,
        height: 1.2,
        letterSpacing: 0,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurface.withValues(
          alpha: enabled ? 1 : .3,
        ),
      );
}
