import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppConversionPreviewTokens {
  static const arrowSize = 18.0;
  static const avatarSize = 32.0;

  static TextStyle headingFor(BuildContext context) =>
      (context.textTheme.titleLarge ?? const TextStyle()).copyWith(
        fontSize: 20,
        fontWeight: .w700,
        letterSpacing: -.3,
      );

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 14,
        fontWeight: .w600,
        color: context.colorScheme.onSurface,
      );

  static TextStyle captionFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontWeight: .w500,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle originalAmountFor(BuildContext context) =>
      AppTypography.amountStyleFor(context).copyWith(
        fontSize: 15,
        fontWeight: .w500,
        height: 1.3,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle convertedAmountFor(BuildContext context) =>
      AppTypography.amountStyleFor(context)
          .copyWith(fontSize: 18, fontWeight: .w700, height: 1.3);

  static BoxDecoration panelFor(BuildContext context) => BoxDecoration(
    color: context.colorScheme.surfaceContainerLow,
    borderRadius: .circular(AppRadii.control),
    border: Border.all(color: context.colorScheme.outlineVariant),
  );
}
