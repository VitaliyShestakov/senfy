import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/sheet_header_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppDeleteActionsMenuTokens {
  static const itemHeight = 52.0;

  static const BoxConstraints constraints = .new(minWidth: 220, maxWidth: 320);

  static const EdgeInsets itemPadding = .symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.md,
  );

  static const Offset offset = .new(0, AppSpacing.sm);

  static ButtonStyle buttonFor(BuildContext context) => IconButton.styleFrom(
    minimumSize: const .square(AppSheetHeaderTokens.actionSize),
    backgroundColor: context.colorScheme.surfaceContainerLow,
    foregroundColor: context.colorScheme.onSurface,
    overlayColor: context.colorScheme.onSurface.withValues(alpha: .06),
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
  );

  static ShapeBorder shapeFor(BuildContext context) => RoundedRectangleBorder(
    borderRadius: .circular(AppRadii.control),
    side: BorderSide(color: context.colorScheme.outlineVariant),
  );

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: .w500,
        letterSpacing: 0,
        color: context.colorScheme.error,
      );
}
