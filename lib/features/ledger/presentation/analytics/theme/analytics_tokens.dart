import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/outlined_action_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_typography.dart';
import 'package:flutter/material.dart';

abstract final class AppAnalyticsTokens {
  static const chartHeight = 224.0;
  static const chartBarWidth = 9.0;
  static const chartBarsGap = 3.0;
  static const chartTargetIntervals = 3;
  static const progressHeight = 6.0;
  static const categoryAvatarSize = 36.0;
  static const iconSize = 18.0;
  static const metricIconSize = 20.0;
  static const metricIconRadius = 8.0;

  static ButtonStyle addBudgetStyleFor(BuildContext context) =>
      AppOutlinedActionTokens.styleFor(context).copyWith(
        minimumSize: const WidgetStatePropertyAll(Size(0, 40)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
        ),
      );

  static TextStyle titleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontWeight: .w700,
        letterSpacing: -.2,
        color: context.colorScheme.onSurface,
      );

  static TextStyle amountFor(BuildContext context) =>
      (context.textTheme.headlineSmall ?? const TextStyle()).copyWith(
        fontSize: 25,
        fontWeight: .w700,
        letterSpacing: -.5,
        height: 1.2,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurface,
      );

  static TextStyle detailFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 12,
        height: 1.45,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle chartLabelFor(BuildContext context) => detailFor(context)
      .copyWith(
        height: 1.2,
        letterSpacing: 0,
        fontFeatures: AppTypography.figures,
      );

  static TextStyle chartTooltipFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        color: context.colorScheme.onInverseSurface,
        fontWeight: .w600,
        height: 1.5,
        fontFeatures: AppTypography.figures,
      );

  static Color metricColorFor(BuildContext context, EntryType type) =>
      switch (type) {
        .expense => context.colors.expense,
        .income => context.colors.income,
      };

  static TextStyle comparisonAmountFor(
    BuildContext context, {
    required EntryType type,
  }) => amountFor(context).copyWith(
    fontSize: 22,
    letterSpacing: 0,
    color: Color.alphaBlend(
      context.colorScheme.onSurface.withValues(alpha: .12),
      metricColorFor(context, type),
    ),
  );

  static TextStyle comparisonPreviousAmountFor(BuildContext context) =>
      amountFor(context).copyWith(
        fontSize: 22,
        letterSpacing: 0,
        fontWeight: .w500,
        color: context.colorScheme.onSurfaceVariant,
      );

  static Color balanceColorFor(BuildContext context, int balance) =>
      balance == 0
      ? context.colorScheme.onSurface
      : Color.alphaBlend(
          context.colorScheme.onSurface.withValues(alpha: .12),
          balance > 0 ? context.colors.income : context.colors.expense,
        );

  static TextStyle balanceAmountFor(BuildContext context, int balance) =>
      amountFor(context).copyWith(
        fontSize: 20,
        fontWeight: .w600,
        color: balanceColorFor(context, balance),
      );

  static BoxDecoration balanceSummaryFor(BuildContext context, int balance) =>
      BoxDecoration(
        border: Border.all(
          color: balance == 0
              ? context.colorScheme.outlineVariant
              : balanceColorFor(context, balance).withValues(alpha: .3),
        ),
        borderRadius: .circular(AppRadii.control),
      );

  static TextStyle categoryCurrentAmountFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 18,
        fontWeight: .w700,
        height: 1.3,
        letterSpacing: 0,
        color: context.colorScheme.onSurface,
      );

  static TextStyle categoryPreviousAmountFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 16,
        fontWeight: .w500,
        height: 1.3,
        letterSpacing: 0,
        color: context.colorScheme.onSurfaceVariant,
      );

  static TextStyle changeFor(BuildContext context, Color color) =>
      (context.textTheme.labelMedium ?? const TextStyle()).copyWith(
        fontSize: 12,
        fontWeight: .w600,
        height: 1.4,
        letterSpacing: 0,
        fontFeatures: AppTypography.figures,
        color: Color.alphaBlend(
          context.colorScheme.onSurface.withValues(alpha: .18),
          color,
        ),
      );

  static BoxDecoration metricIconFor(BuildContext context, EntryType type) =>
      BoxDecoration(
        border: Border.all(
          color: metricColorFor(context, type).withValues(alpha: .45),
          width: 1.2,
        ),
        borderRadius: .circular(metricIconRadius),
      );

  static BoxDecoration changeSurfaceFor(Color color) => BoxDecoration(
    color: color.withValues(alpha: .08),
    borderRadius: .circular(AppSpacing.sm),
  );

  static Color changeColorFor(
    BuildContext context, {
    required EntryType type,
    required int delta,
    required bool hasPrevious,
  }) {
    if (!hasPrevious || delta == 0) {
      return context.colorScheme.onSurfaceVariant;
    }
    final favorable = switch (type) {
      .expense => delta < 0,
      .income => delta > 0,
    };
    return favorable ? context.colors.income : context.colors.expense;
  }

  static Color gridColorFor(BuildContext context) => context
      .colorScheme
      .outlineVariant
      .withValues(alpha: MediaQuery.highContrastOf(context) ? .8 : .35);
}
