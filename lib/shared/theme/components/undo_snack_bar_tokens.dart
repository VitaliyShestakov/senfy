import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppUndoSnackBarTokens {
  static const duration = Duration(seconds: 5);
  static const countdownSize = 30.0;
  static const progressWidth = 2.0;

  static Color backgroundFor(BuildContext context) =>
      context.isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

  static Color outlineFor(BuildContext context) =>
      MediaQuery.highContrastOf(context)
      ? context.colorScheme.outline
      : context.isDark
      ? AppColors.mutedDark.withValues(alpha: .42)
      : AppColors.inputOutlineLight.withValues(alpha: .9);

  static TextStyle messageStyleFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        color: context.colorScheme.onSurface,
        fontWeight: .w500,
      );

  static TextStyle countdownStyleFor(BuildContext context) =>
      (context.textTheme.labelMedium ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontFeatures: AppTypography.figures,
        fontSize: 12,
        fontWeight: .w600,
        color: context.colorScheme.primary,
      );
}
