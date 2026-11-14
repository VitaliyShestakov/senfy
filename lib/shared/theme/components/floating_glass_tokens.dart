import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// Shared material density for floating navigation and notifications.
abstract final class AppFloatingGlassTokens {
  static const actionSize = 56.0;
  static const actionIconSize = 26.0;

  static GlassFinish finishFor(BuildContext context) => context.isDark
      ? GlassFinish.regularDark.copyWith(
          blurSigmaLogical: 8,
          tint: AppColors.surfaceDark.withValues(alpha: .9),
          rim: AppColors.onBrand.withValues(alpha: .24),
        )
      : GlassFinish.regularLight.copyWith(
          blurSigmaLogical: 8,
          tint: AppColors.surfaceLight.withValues(alpha: .88),
          rim: AppColors.onBrand.withValues(alpha: .9),
        );

  static Color overlayFor(BuildContext context) {
    final surface = context.isDark
        ? AppColors.surfaceDark
        : AppColors.surfaceLight;
    if (MediaQuery.highContrastOf(context)) {
      return surface;
    }
    return surface.withValues(alpha: context.isDark ? .48 : .58);
  }

  static BorderSide outlineFor(BuildContext context) => BorderSide(
    color: MediaQuery.highContrastOf(context)
        ? context.colorScheme.onSurface
        : context.isDark
        ? AppColors.mutedDark.withValues(alpha: .42)
        : AppColors.inputOutlineLight.withValues(alpha: .9),
    width: MediaQuery.highContrastOf(context) ? 2 : .8,
  );

  static List<BoxShadow> actionShadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .24 : .12,
      ),
      blurRadius: AppSpacing.md,
      spreadRadius: -2,
      offset: const Offset(0, 4),
    ),
  ];
}
