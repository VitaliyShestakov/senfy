import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppSummaryCardTokens {
  static const _sheenLight = Color(0xFFF5F8FB);
  static const _sheenDark = Color(0xFF24313B);
  static const balanceSize = 36.0;
  static const compactBalanceSize = 28.0;
  static const metricIconSize = 18.0;
  static const walletSize = 24.0;

  static LinearGradient sheenFor(BuildContext context) => LinearGradient(
    begin: .topLeft,
    end: .bottomRight,
    colors: <Color>[
      context.colorScheme.surface,
      context.isDark ? _sheenDark : _sheenLight,
    ],
    stops: const <double>[.25, 1],
  );

  static Color dividerFor(BuildContext context) =>
      context.colorScheme.outlineVariant.withValues(alpha: .55);

  static List<BoxShadow> shadowsFor(BuildContext context) => <BoxShadow>[
    BoxShadow(
      color: context.colorScheme.shadow.withValues(
        alpha: context.isDark ? .16 : .04,
      ),
      blurRadius: AppSpacing.xxl,
      spreadRadius: -4,
      offset: const Offset(0, 8),
    ),
  ];

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: 14,
        height: 1.35,
        fontWeight: .w500,
        color: context.colorScheme.onSurfaceVariant,
      );

  static Color outlineFor(BuildContext context) =>
      (context.isDark ? AppColors.mutedDark : AppColors.inputOutlineLight)
          .withValues(alpha: .4);

  static TextStyle balanceFor(BuildContext context, {required bool negative}) =>
      (context.textTheme.headlineLarge ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: balanceSize,
        fontWeight: .w700,
        fontFeatures: AppTypography.figures,
        letterSpacing: 0,
        height: 1.15,
        color: negative
            ? context.colors.expense
            : context.colorScheme.onSurface,
      );

  static TextStyle metricFor(BuildContext context) =>
      AppTypography.amountStyleFor(context)
          .copyWith(fontSize: 18, height: 1.25);

  static TextStyle metricLabelFor(BuildContext context) =>
      (context.textTheme.bodySmall ?? const TextStyle()).copyWith(
        fontSize: 13,
        height: 1.3,
        fontWeight: .w500,
        color: context.colorScheme.onSurfaceVariant,
      );

  static double metricDividerHeightFor(BuildContext context) =>
      context.textScaler.scale(13) * 1.3 +
      AppSpacing.sm +
      context.textScaler.scale(18) * 1.25;
}
