import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/confirmation_dialog_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppSubscriptionTokens {
  static BoxDecoration planBadgeFor(
    BuildContext context, {
    required bool active,
  }) => BoxDecoration(
    color:
        (active ? context.colors.premium : context.colorScheme.onSurfaceVariant)
            .withValues(alpha: .09),
    borderRadius: .circular(AppRadii.control),
    border: Border.all(
      color:
          (active ? context.colors.premium : context.colorScheme.outlineVariant)
              .withValues(alpha: .35),
    ),
  );
}

abstract final class AppAccessCodeDialogTokens {
  static const maxWidth = AppConfirmationDialogTokens.maxWidth;
  static const buttonHeight = AppConfirmationDialogTokens.buttonHeight;

  static ShapeBorder shapeFor(BuildContext context) => RoundedRectangleBorder(
    borderRadius: .circular(AppConfirmationDialogTokens.radius),
    side: BorderSide(
      color: context.colorScheme.outlineVariant.withValues(alpha: .65),
    ),
  );

  static TextStyle titleFor(BuildContext context) =>
      AppConfirmationDialogTokens.titleFor(context);

  static TextStyle inputFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontWeight: .w500,
        letterSpacing: .3,
      );

  static TextStyle errorFor(BuildContext context) =>
      (context.theme.inputDecorationTheme.errorStyle ??
              context.textTheme.bodySmall ??
              const TextStyle())
          .copyWith(color: context.colorScheme.error);

  static ButtonStyle activateFor(BuildContext context) =>
      FilledButton.styleFrom(
        minimumSize: const Size(0, buttonHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        backgroundColor: context.colorScheme.primary,
        foregroundColor: context.colorScheme.onPrimary,
        textStyle: AppConfirmationDialogTokens.actionFor(context),
      );

  static ButtonStyle cancelFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        minimumSize: const Size(0, buttonHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        foregroundColor: context.colorScheme.onSurfaceVariant,
        side: BorderSide(color: context.colorScheme.outlineVariant),
        textStyle: AppConfirmationDialogTokens.actionFor(context),
      );
}
