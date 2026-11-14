import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppFilterTokens {
  static const minHeight = 44.0;
  static const minimumCategoryWidth = 160.0;
  static const iconSize = 18.0;
  static const fontSize = 14.0;
  static const inset = AppSpacing.md;
  static const gap = AppSpacing.sm;

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: fontSize,
        height: 1.3,
        fontWeight: .w500,
      );

  static TextStyle resetLabelFor(BuildContext context) =>
      labelFor(context).copyWith(fontWeight: .w600);

  static TextStyle resultsTitleFor(BuildContext context) =>
      AppTypography.sectionTitleFor(context);

  static TextStyle resultsCountFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: .w500,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurfaceVariant,
      );
}
