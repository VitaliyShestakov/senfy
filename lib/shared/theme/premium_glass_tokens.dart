import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

import '../extensions/build_context_extensions.dart';
import 'app_tokens.dart';

enum PremiumGlassVariant { badge, action, card }

abstract final class AppPremiumGlassTokens {
  static const _gold = Color(0xFFF0D8A0);
  static const _medallionLight = Color(0xFF293640);
  static const _medallionDark = Color(0xFF111A22);
  static const pressedScale = .985;
  static const pressDuration = Duration(milliseconds: 140);
  static const minHeight = 44.0;

  static Color foregroundFor(BuildContext context) =>
      context.colorScheme.onSurface;

  static Color outlineFor(BuildContext context) =>
      (context.isDark ? AppColors.mutedDark : AppColors.inputOutlineLight)
          .withValues(alpha: MediaQuery.highContrastOf(context) ? 1 : .55);

  static GlassFinish finishFor(BuildContext context) => context.isDark
      ? GlassFinish.regularDark.copyWith(
          tint: AppColors.surfaceDark.withValues(alpha: .82),
          rim: AppColors.onBrand.withValues(alpha: .22),
        )
      : GlassFinish.regularLight.copyWith(
          tint: AppColors.surfaceLight.withValues(alpha: .78),
          rim: AppColors.onBrand.withValues(alpha: .80),
        );

  static BorderRadius radiusFor(PremiumGlassVariant variant) =>
      switch (variant) {
        .badge || .action => .circular(minHeight),
        .card => .circular(AppRadii.card),
      };

  static EdgeInsets paddingFor(PremiumGlassVariant variant) =>
      switch (variant) {
        .badge => const .symmetric(horizontal: AppSpacing.sm, vertical: 6),
        .action => const .symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        .card => const .all(AppSpacing.lg),
      };

  static double iconSizeFor(PremiumGlassVariant variant) => switch (variant) {
    .badge => 14,
    .action => 18,
    .card => 22,
  };

  static double gapFor(PremiumGlassVariant variant) =>
      variant == .badge ? 6 : AppSpacing.md;

  static double iconPaddingFor(PremiumGlassVariant variant) =>
      switch (variant) {
        .badge => AppSpacing.xs,
        .action => 6,
        .card => 10,
      };

  static Color iconForegroundFor(BuildContext context) => _gold;

  static BoxDecoration iconDecorationFor(
    BuildContext context,
    PremiumGlassVariant variant,
  ) => BoxDecoration(
    borderRadius: .circular(variant == .badge ? 7 : AppRadii.control),
    gradient: const LinearGradient(
      begin: .topLeft,
      end: .bottomRight,
      colors: <Color>[_medallionLight, _medallionDark],
    ),
    border: Border.all(color: _gold.withValues(alpha: .3), width: .7),
  );

  static BoxDecoration arrowDecorationFor(BuildContext context) =>
      BoxDecoration(
        shape: .circle,
        color: foregroundFor(context)
            .withValues(alpha: context.isDark ? .08 : .04),
      );

  static TextStyle labelFor(
    BuildContext context,
    PremiumGlassVariant variant,
  ) => (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
    color: foregroundFor(context),
    fontSize: switch (variant) {
      .badge => 12,
      .action => 14,
      .card => 16,
    },
    fontWeight: .w600,
    height: 1.25,
    letterSpacing: 0,
  );

  static LinearGradient sheenFor(BuildContext context) => LinearGradient(
    begin: .topLeft,
    end: .bottomRight,
    stops: const <double>[0, .55, 1],
    colors: <Color>[
      AppColors.onBrand.withValues(alpha: context.isDark ? .07 : .42),
      AppColors.transparent,
      _gold.withValues(alpha: context.isDark ? .04 : .025),
    ],
  );

  static Color pressedOverlayFor(BuildContext context) =>
      _gold.withValues(alpha: context.isDark ? .12 : .07);

  static List<BoxShadow> shadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .20 : .07,
      ),
      blurRadius: 20,
      spreadRadius: -6,
      offset: const Offset(0, 6),
    ),
  ];
}
