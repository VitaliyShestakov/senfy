import 'dart:math' as math;

import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppGlassNavigationTokens {
  static const height = 72.0;
  static const horizontalMargin = AppSpacing.lg;
  static const verticalMargin = AppSpacing.sm;
  static const inset = 6.0;
  static const actionSize = 52.0;
  static const actionSlotWidth = actionSize + AppSpacing.sm;
  static const actionIconSize = 28.0;
  static const iconSize = 20.0;
  static const labelSize = 11.0;
  static const labelHeight = 1.2;
  static const EdgeInsets itemPadding = .symmetric(horizontal: 2, vertical: 3);
  static const selectionSpring = SpringDescription(
    mass: 1,
    stiffness: 280,
    damping: 28,
  );
  static const selectionTolerance = Tolerance(distance: .1, velocity: .1);
  static const selectionStretch = .16;
  static const selectionSquash = .35;
  static const selectionSpeed = 1800.0;
  static const selectionRimOpacity = .12;
  static const iconTransitionDuration = Duration(milliseconds: 160);
  static const dropLiftDuration = Duration(milliseconds: 140);
  static const dropReleaseDuration = Duration(milliseconds: 220);
  static const dropGrow = 5.0;
  static const dropZoom = 1.08;
  static const dropStretch = .08;
  static const dropMargin = AppSpacing.md;
  static const dragSlop = 4.0;

  static double heightFor(BuildContext context) => math.max(
    height,
    iconSize +
        AppSpacing.xs +
        context.textScaler.scale(labelSize) * labelHeight +
        itemPadding.vertical +
        inset * 2,
  );

  static GlassFinish finishFor(BuildContext context) =>
      context.isDark ? .regularDark : .regularLight;

  static GlassTierChoice tierFor(BuildContext context) =>
      MediaQuery.highContrastOf(context)
      ? const .new(.opaque, .pinnedByHost)
      : .byDefault;

  static Color foregroundFor(BuildContext context) =>
      context.colorScheme.onSurface;

  static Color actionForegroundFor(BuildContext context) =>
      foregroundFor(context);

  static BorderSide outlineFor(BuildContext context) => BorderSide(
    color: MediaQuery.highContrastOf(context)
        ? foregroundFor(context)
        : context.isDark
        ? AppColors.mutedDark.withValues(alpha: .42)
        : AppColors.inputOutlineLight.withValues(alpha: .9),
    width: MediaQuery.highContrastOf(context) ? 2 : .8,
  );

  static BoxDecoration actionOutlineFor(BuildContext context) {
    final highContrast = MediaQuery.highContrastOf(context);
    return BoxDecoration(
      shape: .circle,
      border: Border.fromBorderSide(outlineFor(context)),
      gradient: highContrast
          ? null
          : LinearGradient(
              begin: .topLeft,
              end: .bottomRight,
              colors: <Color>[
                AppColors.onBrand.withValues(alpha: context.isDark ? .10 : .32),
                AppColors.onBrand.withValues(alpha: .02),
              ],
            ),
    );
  }

  static BoxDecoration actionShadowFor(BuildContext context) => BoxDecoration(
    shape: .circle,
    boxShadow: MediaQuery.highContrastOf(context)
        ? const <BoxShadow>[]
        : <BoxShadow>[
            BoxShadow(
              color: context.colorScheme.shadow.withValues(
                alpha: context.isDark ? .16 : .06,
              ),
              blurRadius: AppSpacing.sm,
              spreadRadius: -1,
              offset: const Offset(0, 2),
            ),
          ],
  );

  static Color selectionFor(BuildContext context) =>
      foregroundFor(context).withValues(alpha: context.isDark ? .14 : .08);

  static TextStyle labelStyleFor(
    BuildContext context, {
    required bool selected,
  }) => (context.textTheme.labelSmall ?? const TextStyle()).copyWith(
    fontSize: labelSize,
    height: labelHeight,
    fontWeight: selected ? .w600 : .w500,
    letterSpacing: 0,
    color: foregroundFor(context),
  );

  static List<BoxShadow> shadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .22 : .10,
      ),
      blurRadius: AppSpacing.xxl,
      spreadRadius: -4,
      offset: const Offset(0, 6),
    ),
  ];

  static bool reduceMotionFor(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ||
      MediaQuery.accessibleNavigationOf(context);
}
