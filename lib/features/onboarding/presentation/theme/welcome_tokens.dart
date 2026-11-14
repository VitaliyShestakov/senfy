import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppWelcomeTokens {
  static const contentWidth = 480.0;
  static const brandSize = 48.0;
  static const actionHeight = 56.0;
  static const privacyIconSize = 18.0;
  static const legalLinkHeight = 32.0;

  static final legalLinkStyle = TextButton.styleFrom(
    minimumSize: const Size(0, legalLinkHeight),
    padding: const .symmetric(
      horizontal: AppSpacing.sm,
      vertical: AppSpacing.xs,
    ),
    tapTargetSize: .shrinkWrap,
  );

  static TextStyle brandFor(BuildContext context) =>
      (context.textTheme.headlineMedium ?? const TextStyle()).copyWith(
        fontSize: 28,
        height: 1.1,
        fontWeight: .w800,
        letterSpacing: -.8,
        color: context.colorScheme.onSurface,
      );

  static TextStyle headlineFor(BuildContext context) =>
      (context.textTheme.headlineLarge ?? const TextStyle()).copyWith(
        fontSize: 34,
        height: 1.12,
        fontWeight: .w700,
        letterSpacing: -.8,
        color: context.colorScheme.onSurface,
      );

  static TextStyle descriptionFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontSize: 17,
        height: 1.45,
        fontWeight: .w400,
        letterSpacing: 0,
        color: context.colorScheme.onSurface,
      );

  static TextStyle privacyFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.4,
        fontWeight: .w500,
        letterSpacing: 0,
        color: context.colorScheme.onSurfaceVariant,
      );

  static ButtonStyle actionStyleFor(BuildContext context) =>
      FilledButton.styleFrom(
        minimumSize: const Size(0, actionHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.lg,
        ),
        textStyle: context.textTheme.titleMedium,
      );
}
