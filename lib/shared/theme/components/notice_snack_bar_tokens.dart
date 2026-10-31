import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/floating_glass_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

abstract final class AppNoticeSnackBarTokens {
  static const duration = Duration(milliseconds: 2500);
  static const leadingSize = AppSizes.icon + AppSpacing.sm;
  static const radius = AppRadii.control;
  static const EdgeInsets padding = .symmetric(
    horizontal: AppSpacing.md,
    vertical: AppSpacing.sm,
  );
  static const EdgeInsets margin = .fromLTRB(
    AppSpacing.xl,
    0,
    AppSpacing.xl,
    AppSpacing.md,
  );

  static GlassFinish finishFor(BuildContext context) =>
      AppFloatingGlassTokens.finishFor(context);

  static BoxDecoration decorationFor(BuildContext context) => BoxDecoration(
    borderRadius: .circular(radius),
    // Keep chart colours and labels behind the glass from competing with text.
    color: AppFloatingGlassTokens.overlayFor(context),
    border: Border.all(
      color: context.isDark
          ? AppColors.mutedDark.withValues(alpha: .42)
          : AppColors.inputOutlineLight.withValues(alpha: .9),
    ),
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
