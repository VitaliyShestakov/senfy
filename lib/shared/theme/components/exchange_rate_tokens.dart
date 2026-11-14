import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppExchangeRateTokens {
  static const inputFontSize = 24.0;
  static const directionMinWidth = 300.0;
  static const directionMaxFontSize = 20.0;

  static ButtonStyle currencyButtonFor(BuildContext context) =>
      TextButton.styleFrom(
        foregroundColor: context.colorScheme.primary,
        padding: .zero,
        minimumSize: const Size(0, kMinInteractiveDimension),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
      );

  static TextStyle inputStyleFor(BuildContext context) =>
      (context.textTheme.headlineSmall ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: inputFontSize,
        fontWeight: .w600,
        fontFeatures: AppTypography.figures,
        letterSpacing: 0,
        height: 1.2,
        color: context.colorScheme.onSurface,
      );
}
