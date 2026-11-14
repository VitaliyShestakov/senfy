import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/confirmation_dialog_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppBackupRestoreDialogTokens {
  static const maxWidth = 380.0;
  static const buttonHeight = 52.0;
  static const buttonIconSize = 20.0;

  static TextStyle titleFor(BuildContext context) =>
      AppConfirmationDialogTokens.titleFor(context).copyWith(fontSize: 22);

  static TextStyle warningFor(BuildContext context) =>
      AppConfirmationDialogTokens.bodyFor(context).copyWith(
        fontSize: 16,
        fontWeight: .w600,
        color: context.colorScheme.onSurface,
      );

  static TextStyle bodyFor(BuildContext context) =>
      AppConfirmationDialogTokens.bodyFor(context)
          .copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant);

  static BoxDecoration iconDecorationFor(BuildContext context) => BoxDecoration(
    color: context.colorScheme.surfaceContainerLow,
    borderRadius: .circular(AppRadii.control),
    border: Border.all(color: context.colorScheme.outlineVariant),
  );

  static ButtonStyle saveStyleFor(BuildContext context) =>
      FilledButton.styleFrom(
        minimumSize: const Size(0, buttonHeight),
        backgroundColor: context.colorScheme.primary,
        foregroundColor: context.colorScheme.onPrimary,
        textStyle: AppConfirmationDialogTokens.actionFor(context),
      );

  static ButtonStyle replaceStyleFor(BuildContext context) =>
      AppConfirmationDialogTokens.deleteStyleFor(context).copyWith(
        minimumSize: const WidgetStatePropertyAll(Size(0, buttonHeight)),
      );

  static ButtonStyle cancelStyleFor(BuildContext context) =>
      TextButton.styleFrom(
        minimumSize: const Size(0, AppSizes.listLeadingSize),
        foregroundColor: context.colorScheme.onSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        textStyle: AppConfirmationDialogTokens.actionFor(context),
      );
}
