import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/amount_keypad_tokens.dart';
import 'package:cashify/shared/theme/components/sheet_header_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_typography.dart';
import 'package:flutter/material.dart';

abstract final class AppEntryEditorTokens {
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
        AppAmountKeypadTokens.keyHeightFor(context, height) * 4 +
        AppAmountKeypadTokens.keypadGap * 3 +
        AppSpacing.sm * 2;
    return height < header + keypad + 160;
  }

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
}
