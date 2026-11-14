import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppPeriodPickerTokens {
  static const minHeight = 44.0;
  static const currentIconSize = 20.0;

  static Color statusBackgroundFor(BuildContext context) =>
      context.isDark ? AppColors.inputDark : AppColors.inputLight;

  static ButtonStyle returnButtonFor(
    BuildContext context, {
    required bool isCurrent,
  }) => IconButton.styleFrom(
    minimumSize: const .square(minHeight),
    padding: const .all(AppSpacing.md),
    backgroundColor: context.colorScheme.primary.withValues(alpha: .10),
    foregroundColor: context.colorScheme.primary,
    disabledBackgroundColor: statusBackgroundFor(context),
    disabledForegroundColor: context.colorScheme.onSurfaceVariant.withValues(
      alpha: .45,
    ),
    side: BorderSide(
      color: isCurrent
          ? context.colorScheme.outlineVariant.withValues(alpha: .5)
          : context.colorScheme.primary.withValues(alpha: .5),
    ),
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
  );

  static TextStyle periodLabelFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: 17,
        fontWeight: .w700,
        fontFeatures: AppTypography.figures,
        letterSpacing: 0,
        color: context.colorScheme.onSurface,
      );
}
