import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppFeatureDiscoveryTokens {
  static const labelWidth = 360.0;
  static const EdgeInsets cardPadding = .symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.md,
  );
  static const cardElevation = 8.0;
  static const progressHeight = 4.0;
  static const actionHeight = 48.0;
  static const actionIconSize = 20.0;
  static const targetPadding = 8.0;
  static const pointerLength = AppSpacing.xxl;
  static const pointerGap = AppSpacing.sm;
  static const pointerInset = AppSpacing.xxl;
  static const pointerHead = 5.0;
  static const labelGap = pointerLength + pointerGap * 2;
  static const strokeWidth = 2.0;
  static const highlightColor = Colors.white;
  static const scrim = Color(0x80000000);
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
        fontSize: 22,
        height: 1.2,
        fontWeight: .w700,
        letterSpacing: -.3,
      );

  static TextStyle bodyStyleFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 15,
        height: 1.4,
        fontWeight: .w400,
        color: context.colorScheme.onSurfaceVariant,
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
        fontSize: 15,
        height: 1.3,
        fontWeight: .w600,
        letterSpacing: 0,
        color: context.colorScheme.onPrimary,
      );

  static ButtonStyle nextStyleFor(BuildContext context) =>
      FilledButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .all(AppSpacing.md),
        backgroundColor: context.colorScheme.primary,
        foregroundColor: context.colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: context.colorScheme.onPrimary.withValues(alpha: .08),
        textStyle: actionLabelFor(context),
      );

  static ButtonStyle backStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .all(AppSpacing.md),
        foregroundColor: context.colorScheme.onSurfaceVariant,
        backgroundColor: AppColors.transparent,
        side: BorderSide(color: context.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
        textStyle: actionLabelFor(context)
            .copyWith(color: context.colorScheme.onSurfaceVariant),
      );
}
