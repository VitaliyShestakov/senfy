import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_typography.dart';
import 'package:flutter/material.dart';

abstract final class AppExchangeRateTokens {
  static const inputFontSize = 24.0;
  static const directionMinWidth = 260.0;
  static const directionMaxFontSize = 20.0;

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
