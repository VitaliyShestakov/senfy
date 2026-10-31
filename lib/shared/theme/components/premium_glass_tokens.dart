import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

enum PremiumGlassVariant { badge, action, card }

abstract final class AppPremiumGlassTokens {
  static const _goldLight = Color(0xFF946921);
  static const _goldDark = Color(0xFFE4C486);
  static const _surfaceDark = Color(0xFF192C36);
  static const _sheenDark = Color(0xFF243943);
  static const _surfaceLight = Color(0xFFFFFEFC);
  static const _foregroundDark = Color(0xFFF5F7F9);
  static const _mutedDark = Color(0xFFB7C3CC);
  static const _outlineLight = Color(0xFFD9C7A3);
  static const _outlineDark = Color(0xFF92784C);
  static const _actionLightStart = Color(0xFFFFF6E4);
  static const _actionLightEnd = Color(0xFFF1DEB8);
  static const _actionDarkStart = Color(0xFFFFEDC8);
  static const _actionDarkEnd = Color(0xFFE9CB93);
  static const pressedScale = .985;
  static const pressDuration = Duration(milliseconds: 140);
  static const minHeight = 44.0;
  static const actionHeight = 48.0;
  static const cardHeight = 80.0;
  static const arrowSize = 20.0;
  static const featureIconSize = 24.0;
  static const bannerSeparatorHeight = 32.0;
  static const chartWidth = 170.0;
  static const chartHeight = 100.0;
  static const chartStroke = 1.3;
  static const chartPointRadius = 3.0;

  static Color foregroundFor(
    BuildContext context, [
    PremiumGlassVariant variant = .card,
  ]) => variant == .action || !context.isDark
      ? AppColors.inkLight
      : _foregroundDark;

  static Color secondaryFor(BuildContext context) =>
      context.isDark ? _mutedDark : AppColors.mutedLight;

  static Color goldFor(BuildContext context) =>
      context.isDark ? _goldDark : _goldLight;

  static Color outlineFor(BuildContext context) =>
      MediaQuery.highContrastOf(context)
      ? goldFor(context)
      : context.isDark
      ? _outlineDark
      : _outlineLight;

  static double outlineWidthFor(BuildContext context) =>
      MediaQuery.highContrastOf(context) ? 2 : 1;

  static Color backgroundFor(
    BuildContext context,
    PremiumGlassVariant variant,
  ) => variant == .action
      ? (context.isDark ? _actionDarkStart : _actionLightStart)
      : (context.isDark ? _surfaceDark : AppColors.surfaceLight);

  static GlassFinish finishFor(
    BuildContext context,
    PremiumGlassVariant variant,
  ) {
    final light = variant == .action || !context.isDark;
    final finish = light ? GlassFinish.regularLight : GlassFinish.regularDark;
    return finish.copyWith(
      blurSigmaLogical: 8,
      tint: backgroundFor(context, variant).withValues(alpha: .96),
      rim: outlineFor(context).withValues(alpha: .3),
    );
  }

  static BorderRadius radiusFor(PremiumGlassVariant variant) =>
      switch (variant) {
        .badge => .circular(minHeight / 2),
        .action => .circular(AppRadii.control),
        .card => .circular(AppRadii.card),
      };

  static double heightFor(PremiumGlassVariant variant) => switch (variant) {
    .badge => minHeight,
    .action => actionHeight,
    .card => cardHeight,
  };

  static EdgeInsets paddingFor(PremiumGlassVariant variant) =>
      switch (variant) {
        .badge => const .symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        .action => const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        .card => const .all(AppSpacing.lg),
      };

  static double iconSizeFor(PremiumGlassVariant variant) => switch (variant) {
    .badge => 18,
    .action => 20,
    .card => 28,
  };

  static double gapFor(PremiumGlassVariant variant) =>
      variant == .badge ? AppSpacing.sm : AppSpacing.md;

  static TextStyle labelFor(
    BuildContext context,
    PremiumGlassVariant variant,
  ) => (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
    color: foregroundFor(context, variant),
    fontSize: variant == .badge ? 13 : 16,
    fontWeight: .w600,
    height: 1.25,
    letterSpacing: 0,
  );

  static TextStyle subtitleFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.35,
        color: secondaryFor(context),
      );

  static TextStyle eyebrowFor(BuildContext context) =>
      (context.textTheme.titleSmall ?? const TextStyle()).copyWith(
        fontWeight: .w600,
        color: goldFor(context),
      );

  static TextStyle titleFor(BuildContext context) =>
      (context.textTheme.headlineSmall ?? const TextStyle()).copyWith(
        fontSize: 24,
        fontWeight: .w700,
        letterSpacing: -.5,
        height: 1.2,
        color: foregroundFor(context),
      );

  static TextStyle featureFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontSize: 16,
        height: 1.35,
        fontWeight: .w500,
        letterSpacing: 0,
        color: foregroundFor(context),
      );

  static Color dividerFor(BuildContext context) => context.isDark
      ? _foregroundDark.withValues(alpha: .14)
      : AppColors.inputOutlineLight.withValues(alpha: .6);

  static LinearGradient sheenFor(
    BuildContext context,
    PremiumGlassVariant variant,
  ) => LinearGradient(
    begin: .topLeft,
    end: .bottomRight,
    colors: variant == .action
        ? <Color>[
            context.isDark ? _actionDarkStart : _actionLightStart,
            context.isDark ? _actionDarkEnd : _actionLightEnd,
          ]
        : <Color>[
            context.isDark ? _sheenDark : AppColors.surfaceLight,
            context.isDark ? _surfaceDark : _surfaceLight,
          ],
  );

  static Color pressedOverlayFor(BuildContext context) =>
      goldFor(context).withValues(alpha: context.isDark ? .1 : .06);

  static List<BoxShadow> shadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .18 : .07,
      ),
      blurRadius: 20,
      spreadRadius: -6,
      offset: const Offset(0, 6),
    ),
  ];
}
