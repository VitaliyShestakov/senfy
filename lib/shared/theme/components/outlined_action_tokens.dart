import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppOutlinedActionTokens {
  static const minHeight = 48.0;
  static const iconSize = 20.0;
  static const checkSize = 22.0;
  static const progressSize = 18.0;

  static ButtonStyle iconStyleFor(
    BuildContext context, {
    required bool enabled,
  }) => IconButton.styleFrom(
    minimumSize: const .square(minHeight),
    backgroundColor: AppColors.transparent,
    disabledBackgroundColor: AppColors.transparent,
    foregroundColor: context.colorScheme.primary,
    side: BorderSide(
      color: enabled
          ? context.colorScheme.primary.withValues(alpha: .35)
          : context.colorScheme.outlineVariant,
    ),
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
    splashFactory: NoSplash.splashFactory,
    overlayColor: context.colorScheme.primary.withValues(alpha: .06),
  );

  static ButtonStyle styleFor(BuildContext context) => OutlinedButton.styleFrom(
    minimumSize: const Size(0, minHeight),
    padding: const .symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.md,
    ),
    backgroundColor: AppColors.transparent,
    foregroundColor: context.colorScheme.primary,
    side: BorderSide(color: context.colorScheme.primary.withValues(alpha: .35)),
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
    splashFactory: NoSplash.splashFactory,
    overlayColor: context.colorScheme.primary.withValues(alpha: .06),
    textStyle: context.textTheme.labelLarge?.copyWith(fontWeight: .w600),
  );
}
