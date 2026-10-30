import 'package:flutter/material.dart';

import '../extensions/build_context_extensions.dart';
import 'app_tokens.dart';

abstract final class AppSettingsTokens {
  static const sectionPadding = EdgeInsets.fromLTRB(
    AppSpacing.xs,
    AppSpacing.xl,
    AppSpacing.xs,
    AppSpacing.md,
  );
  static const noteIconSize = 20.0;

  static TextStyle sectionTitleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 18,
        fontWeight: .w600,
        height: 1.3,
        letterSpacing: -.2,
        color: context.colorScheme.onSurface,
      );

  static TextStyle noteFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.4,
        color: context.colorScheme.onSurfaceVariant,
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

  static TextStyle footerBrandFor(BuildContext context) =>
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

  static Color footerDividerFor(BuildContext context) =>
      context.colorScheme.outlineVariant.withValues(alpha: .6);

  static BoxDecoration versionDecorationFor(BuildContext context) =>
      BoxDecoration(
        color: context.isDark ? AppColors.inputDark : AppColors.inputLight,
        borderRadius: .circular(AppSpacing.sm),
        border: Border.all(color: footerDividerFor(context)),
      );

  static BoxDecoration noteDecorationFor(BuildContext context) => BoxDecoration(
    borderRadius: .circular(AppRadii.control),
    border: Border.all(color: context.colorScheme.outlineVariant),
  );

  static ButtonStyle helpStyleFor(BuildContext context) => TextButton.styleFrom(
    minimumSize: const Size(0, AppSizes.listLeadingSize),
    padding: const .symmetric(horizontal: AppSpacing.xs),
    foregroundColor: context.colorScheme.onSurfaceVariant,
    shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
    textStyle: noteFor(context).copyWith(decoration: .underline),
  );
}
