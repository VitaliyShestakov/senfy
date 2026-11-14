import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppSupportMessageTokens {
  static const connectionIconSize = 20.0;
  static const retryIconSize = 18.0;

  static const headerPadding = EdgeInsets.fromLTRB(
    AppSpacing.xxl,
    AppSpacing.lg,
    AppSpacing.xxl,
    AppSpacing.lg,
  );

  static TextStyle connectionTitleFor(BuildContext context) =>
      (context.textTheme.titleSmall ?? const TextStyle()).copyWith(
        fontSize: 14,
        fontWeight: .w600,
        height: 1.35,
        letterSpacing: 0,
        color: context.colorScheme.onSurface,
      );

  static TextStyle connectionBodyFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 13,
        fontWeight: .w400,
        height: 1.45,
        letterSpacing: 0,
        color: context.colorScheme.onSurfaceVariant,
      );

  static ButtonStyle retryStyleFor(BuildContext context) =>
      OutlinedButton.styleFrom(
        padding: const .symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        minimumSize: const Size(0, 40),
        tapTargetSize: .shrinkWrap,
        iconSize: retryIconSize,
        foregroundColor: context.colorScheme.onSurface,
        backgroundColor: context.colorScheme.surface,
        side: BorderSide(color: context.colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
        textStyle: (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
          fontSize: 13,
          fontWeight: .w600,
          height: 1.3,
          letterSpacing: 0,
        ),
      );
}
