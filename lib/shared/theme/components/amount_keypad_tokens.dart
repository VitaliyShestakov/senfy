import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppAmountKeypadTokens {
  static const keypadGap = 8.0;

  static double keyHeightFor(BuildContext context, double availableHeight) =>
      math.max(
        (availableHeight * .068).clamp(44.0, 56.0),
        context.textScaler.scale(26) * 1.2 + 12,
      );

  static TextStyle keyLabelFor(BuildContext context, {required bool enabled}) =>
      (context.textTheme.headlineSmall ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: 26,
        fontWeight: .w600,
        height: 1.2,
        letterSpacing: 0,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurface.withValues(
          alpha: enabled ? 1 : .3,
        ),
      );
}
