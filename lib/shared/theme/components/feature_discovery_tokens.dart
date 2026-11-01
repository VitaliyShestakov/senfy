import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

abstract final class AppFeatureDiscoveryTokens {
  static const labelWidth = 320.0;
  static const EdgeInsets cardPadding = .fromLTRB(
    AppSpacing.xl,
    AppSpacing.sm,
    AppSpacing.xl,
    AppSpacing.xl,
  );
  static const actionHeight = 48.0;
  static const actionIconSize = 20.0;
  static const arrowInset = AppSpacing.xxl;
  static const targetPadding = 8.0;
  static const arrowLength = 32.0;
  static const arrowGap = 10.0;
  static const arrowHead = 7.0;
  static const labelGap = arrowLength + arrowGap + 10.0;
  static const strokeWidth = 2.0;
  static const pointerColor = Colors.white;
  static const scrim = Color(0x99000000);
  static const highContrastScrim = Color(0xCC000000);

  static TextStyle metaStyleFor(BuildContext context) =>
      (context.textTheme.labelMedium ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.3,
        fontWeight: .w600,
        letterSpacing: 0,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle titleStyleFor(BuildContext context) =>
      (context.textTheme.titleLarge ?? const TextStyle()).copyWith(
        fontSize: 21,
        height: 1.25,
        fontWeight: .w700,
        letterSpacing: -.3,
      );

  static TextStyle bodyStyleFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 15,
        height: 1.4,
        fontWeight: .w500,
        color: context.colorScheme.onSurface,
      );

  static ButtonStyle skipStyleFor(BuildContext context) => TextButton.styleFrom(
    minimumSize: const Size(48, 44),
    padding: const .symmetric(
      horizontal: AppSpacing.sm,
      vertical: AppSpacing.xs,
    ),
    tapTargetSize: .shrinkWrap,
    alignment: .center,
    foregroundColor: context.colorScheme.onSurfaceVariant,
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
    splashFactory: NoSplash.splashFactory,
    overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
    textStyle: metaStyleFor(context),
  );

  static TextStyle actionLabelFor(BuildContext context) =>
      (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: .w600,
        letterSpacing: 0,
        color: context.colorScheme.onSurface,
      );

  static ButtonStyle nextStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .all(AppSpacing.md),
        backgroundColor: AppColors.transparent,
        foregroundColor: context.colorScheme.onSurface,
        side: BorderSide(
          color: context.colorScheme.primary.withValues(
            alpha: MediaQuery.highContrastOf(context) ? .85 : .5,
          ),
          width: MediaQuery.highContrastOf(context) ? 2 : 1.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: context.colorScheme.primary.withValues(alpha: .06),
        textStyle: actionLabelFor(context),
      );

  static ButtonStyle backStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        foregroundColor: context.colorScheme.onSurfaceVariant,
        backgroundColor: AppColors.transparent,
        side: BorderSide(
          color: context.colorScheme.onSurfaceVariant.withValues(
            alpha: MediaQuery.highContrastOf(context) ? .8 : .35,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
        textStyle: context.textTheme.labelLarge?.copyWith(
          fontSize: 14,
          height: 1.3,
          fontWeight: .w500,
          letterSpacing: 0,
        ),
      );
}
