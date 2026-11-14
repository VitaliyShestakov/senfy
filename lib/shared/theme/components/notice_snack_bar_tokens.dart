import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/floating_glass_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppNoticeSnackBarTokens {
  static const duration = Duration(milliseconds: 2500);
  static const extendedDuration = Duration(seconds: 10);
  static const leadingSize = 36.0;
  static const iconSize = 20.0;
  static const radius = AppRadii.control;
  static const EdgeInsets padding = .symmetric(
    horizontal: AppSpacing.md,
    vertical: AppSpacing.md,
  );
  static const EdgeInsets margin = .fromLTRB(
    AppSpacing.xl,
    0,
    AppSpacing.xl,
    AppSpacing.md,
  );

  static GlassFinish finishFor(BuildContext context) =>
      AppFloatingGlassTokens.finishFor(context);

  static BoxDecoration decorationFor(
    BuildContext context, {
    Color? accentColor,
  }) => BoxDecoration(
    borderRadius: .circular(radius),
    // Keep chart colours and labels behind the glass from competing with text.
    color: AppFloatingGlassTokens.overlayFor(context),
    border: Border.all(
      color:
          accentColor?.withValues(alpha: context.isDark ? .5 : .3) ??
          (context.isDark
              ? AppColors.mutedDark.withValues(alpha: .42)
              : AppColors.inputOutlineLight.withValues(alpha: .9)),
    ),
  );

  static BoxDecoration iconDecorationFor(Color color) => BoxDecoration(
    borderRadius: .circular(10),
    border: Border.all(color: color.withValues(alpha: .28)),
  );

  static TextStyle titleStyleFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 14,
        fontWeight: .w600,
        height: 1.3,
        color: context.colorScheme.onSurface,
      );

  static TextStyle detailStyleFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.4,
        color: context.colorScheme.onSurfaceVariant,
      );

  static List<BoxShadow> shadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .28 : .14,
      ),
      blurRadius: AppSpacing.lg,
      spreadRadius: -2,
      offset: const Offset(0, 6),
    ),
  ];
}
