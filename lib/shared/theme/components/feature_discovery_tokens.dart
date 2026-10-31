import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

abstract final class AppFeatureDiscoveryTokens {
  static const labelWidth = 320.0;
  static const EdgeInsets cardPadding = .fromLTRB(
    AppSpacing.xl,
    AppSpacing.sm,
    AppSpacing.xl,
    AppSpacing.xl,
  );
  static const actionHeight = 48.0;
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
    padding: const .symmetric(vertical: AppSpacing.xs),
    tapTargetSize: .shrinkWrap,
    alignment: .centerRight,
    foregroundColor: context.colorScheme.onSurfaceVariant,
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
    splashFactory: NoSplash.splashFactory,
    overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
    textStyle: metaStyleFor(context),
  );

  static GlassFinish nextFinishFor(BuildContext context) => context.isDark
      ? GlassFinish.regularDark.copyWith(
          tint: AppColors.inputDark.withValues(alpha: .85),
          rim: AppColors.onBrand.withValues(alpha: .2),
        )
      : GlassFinish.regularLight.copyWith(
          tint: AppColors.inputLight.withValues(alpha: .9),
          rim: AppColors.onBrand.withValues(alpha: .9),
        );

  static TextStyle actionLabelFor(BuildContext context) =>
      (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: .w600,
        color: context.colorScheme.onSurface,
      );

  static BoxDecoration nextOutlineFor(BuildContext context) => BoxDecoration(
    borderRadius: .circular(AppRadii.control),
    border: Border.all(
      color: context.colorScheme.onSurface.withValues(
        alpha: MediaQuery.highContrastOf(context) ? .65 : .18,
      ),
    ),
  );

  static List<BoxShadow> nextShadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .15 : .06,
      ),
      blurRadius: AppSpacing.md,
      spreadRadius: -3,
      offset: const Offset(0, 3),
    ),
  ];

  static ButtonStyle backStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        foregroundColor: context.colorScheme.onSurfaceVariant,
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
          height: 1.3,
          fontWeight: .w500,
        ),
      );
}
