import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppCategoryManagementTokens {
  static const minTitleWidth = 112.0;
  static const actionHeight = 44.0;
  static const actionIconSize = 18.0;

  static TextStyle actionLabelFor(BuildContext context) =>
      (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.3,
        fontWeight: .w600,
      );

  static ButtonStyle actionStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        foregroundColor: context.colorScheme.onSurface,
        side: BorderSide(color: context.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        splashFactory: NoSplash.splashFactory,
        textStyle: actionLabelFor(context),
      );
}
