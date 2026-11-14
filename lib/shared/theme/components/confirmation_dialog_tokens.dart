import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppConfirmationDialogTokens {
  static const maxWidth = 360.0;
  static const radius = 24.0;
  static const iconSize = 48.0;
  static const buttonHeight = 48.0;

  static Color iconBackgroundFor(BuildContext context) =>
      context.colors.expense.withValues(alpha: context.isDark ? .12 : .07);

  static Color destructiveFor(BuildContext context) => Color.alphaBlend(
    context.colorScheme.onSurface.withValues(alpha: .25),
    context.colors.expense,
  );

  static TextStyle bodyFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        color: context.colorScheme.onSurface.withValues(alpha: .85),
        height: 1.45,
      );

  static ButtonStyle cancelStyleFor(BuildContext context) =>
      FilledButton.styleFrom(
        minimumSize: const Size(0, buttonHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        backgroundColor: context.colorScheme.surfaceContainerLow,
        foregroundColor: context.colorScheme.onSurface,
        side: BorderSide(
          color: context.colorScheme.outlineVariant.withValues(alpha: .8),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
        textStyle: actionFor(context),
      );

  static ButtonStyle deleteStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, buttonHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        backgroundColor: AppColors.transparent,
        foregroundColor: destructiveFor(context),
        side: BorderSide(color: context.colors.expense.withValues(alpha: .55)),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: context.colors.expense.withValues(alpha: .08),
        textStyle: actionFor(context),
      );

  static TextStyle titleFor(BuildContext context) =>
      (context.textTheme.titleLarge ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: 20,
        fontWeight: .w700,
        letterSpacing: -.3,
        height: 1.2,
      );

  static TextStyle actionFor(BuildContext context) =>
      (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: 14,
        fontWeight: .w600,
        letterSpacing: 0,
      );
}
