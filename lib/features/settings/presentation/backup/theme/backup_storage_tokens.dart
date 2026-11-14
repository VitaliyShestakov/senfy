import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';

abstract final class AppBackupStorageTokens {
  static BorderSide locationBorderFor(BuildContext context) => BorderSide(
    color: context.colorScheme.primary.withValues(
      alpha: context.isDark ? .4 : .28,
    ),
    width: MediaQuery.highContrastOf(context) ? 2 : 1.2,
  );

  static BorderSide warningBorderFor(BuildContext context) => BorderSide(
    color: context.colorScheme.error.withValues(alpha: .55),
    width: MediaQuery.highContrastOf(context) ? 2 : 1.2,
  );

  static Color warningBackgroundFor(BuildContext context) => Color.alphaBlend(
    context.colorScheme.error.withValues(alpha: context.isDark ? .1 : .045),
    context.colorScheme.surface,
  );

  static TextStyle locationTitleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 16,
        fontWeight: .w700,
        height: 1.25,
        letterSpacing: -.2,
        color: context.isDark ? context.colorScheme.onSurface : Colors.black87,
      );

  static TextStyle locationBodyFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 15,
        fontWeight: .w400,
        height: 1.45,
        letterSpacing: 0,
        color: MediaQuery.highContrastOf(context)
            ? context.colorScheme.onSurface
            : context.colorScheme.onSurfaceVariant,
      );

  static TextStyle warningTitleFor(BuildContext context) =>
      (context.textTheme.titleSmall ?? const TextStyle()).copyWith(
        fontWeight: .w700,
        color: context.colorScheme.error,
      );

  static TextStyle warningBodyFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        height: 1.45,
        color: context.colorScheme.onSurface,
      );
}
