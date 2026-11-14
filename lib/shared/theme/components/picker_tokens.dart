import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppPickerTokens {
  static const contentWidth = 360.0;
  static const actionHeight = 48.0;
  static const rowHeight = 44.0;
  static const visibleRows = 5;
  static const diameterRatio = 2.8;
  static const squeeze = 1.0;
  static const selectionRadius = 6.0;
  static const actionRadius = 10.0;
  static const BorderRadius sheetRadius = .vertical(top: .circular(20));
  static const EdgeInsets headerPadding = .fromLTRB(
    AppSpacing.xl,
    AppSpacing.xl,
    AppSpacing.xl,
    AppSpacing.md,
  );
  static const EdgeInsets wheelPadding = .symmetric(
    horizontal: AppSpacing.xl,
    vertical: AppSpacing.sm,
  );
  static const EdgeInsets actionsPadding = .symmetric(
    horizontal: AppSpacing.xl,
    vertical: AppSpacing.lg,
  );

  static Color selectionFor(BuildContext context) => context
      .colorScheme
      .onSurface
      .withValues(alpha: context.isDark ? .08 : .04);

  static ButtonStyle cancelStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        foregroundColor: context.colorScheme.onSurfaceVariant,
        side: BorderSide(color: context.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: .circular(actionRadius)),
        textStyle: AppTypography.pickerActionStyleFor(context),
      );

  static ButtonStyle doneStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        backgroundColor: AppColors.transparent,
        foregroundColor: context.colorScheme.primary,
        side: BorderSide(
          color: context.colorScheme.primary.withValues(
            alpha: MediaQuery.highContrastOf(context) ? .85 : .5,
          ),
          width: MediaQuery.highContrastOf(context) ? 2 : 1.2,
        ),
        shape: RoundedRectangleBorder(borderRadius: .circular(actionRadius)),
        textStyle: AppTypography.pickerActionStyleFor(context),
      );
}
