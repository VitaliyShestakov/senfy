import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

enum AppAmountInputPresentation { filled, outlined }

abstract final class AppAmountInputTokens {
  static const amountFontSize = 46.0;
  static const amountLineHeight = 1.15;

  static Color backgroundFor(
    BuildContext context,
    AppAmountInputPresentation presentation,
  ) => switch (presentation) {
    .filled => context.colorScheme.primary.withValues(alpha: .08),
    .outlined => context.colorScheme.surface,
  };

  static BoxDecoration currencyDecorationFor(
    BuildContext context,
    AppAmountInputPresentation presentation,
  ) => BoxDecoration(
    color: switch (presentation) {
      .filled => context.colorScheme.primary.withValues(alpha: .12),
      .outlined => AppColors.transparent,
    },
    borderRadius: .circular(AppRadii.control),
    border: presentation == .outlined
        ? Border.all(color: context.colorScheme.outlineVariant)
        : null,
  );

  static double heightFor(BuildContext context) =>
      context.textScaler.scale(amountFontSize) * amountLineHeight +
      AppSpacing.xs;

  static TextStyle amountFor(BuildContext context) =>
      (context.textTheme.headlineLarge ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: amountFontSize,
        fontWeight: .w700,
        height: amountLineHeight,
        letterSpacing: -1,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurface,
      );
}
