import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/settings_action_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

abstract final class AppSettingsTokens {
  static const sectionPadding = EdgeInsets.fromLTRB(
    AppSpacing.xs,
    AppSpacing.xl,
    AppSpacing.xs,
    AppSpacing.md,
  );

  static const noteIconSize = 20.0;

  static const backupHintLeadingSize = AppSizes.listLeadingSize;

  static const preferenceDividerIndent =
      AppSpacing.lg + AppSizes.listLeadingSize + AppSpacing.md;

  static const aboutBrandSize = 64.0;

  static const aboutBrandPadding = EdgeInsets.symmetric(
    vertical: AppSpacing.section,
  );

  static TextStyle sectionTitleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 18,
        fontWeight: .w600,
        height: 1.3,
        letterSpacing: -.2,
        color: context.colorScheme.onSurface,
      );

  static TextStyle storageTitleFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontWeight: .w600,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle storageBodyFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontWeight: .w500,
        height: 1.4,
        color: context.colorScheme.onSurface,
      );

  static TextStyle aboutBrandFor(BuildContext context) =>
      (context.textTheme.titleLarge ?? const TextStyle()).copyWith(
        fontSize: 22,
        fontWeight: .w800,
        letterSpacing: -.6,
        color: context.colorScheme.onSurface,
      );

  static TextStyle versionFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontWeight: .w500,
        color: context.colorScheme.onSurfaceVariant,
      );

  static BoxDecoration noteDecorationFor(BuildContext context) => BoxDecoration(
    borderRadius: .circular(AppRadii.control),
    border: Border.all(color: context.colorScheme.outlineVariant),
  );

  static TextStyle backupHintLinkFor(BuildContext context) =>
      AppSettingsActionTokens.subtitleFor(context)
          .copyWith(fontWeight: .w600, color: context.colorScheme.primary);
}
