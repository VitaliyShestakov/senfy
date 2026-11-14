import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppTheme {
  static ThemeData build(Brightness brightness) {
    final dark = brightness == .dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.brand,
      brightness: brightness,
      surface: dark ? AppColors.surfaceDark : AppColors.surfaceLight,
      primary: dark ? AppColors.primaryDark : AppColors.brand,
    );
    final ink = dark ? AppColors.inkDark : AppColors.inkLight;
    final muted = dark ? AppColors.mutedDark : AppColors.mutedLight;
    final text = ThemeData(
      brightness: brightness,
      fontFamily: AppTypography.family,
    ).textTheme.apply(bodyColor: ink, displayColor: ink);
    const figures = AppTypography.figures;
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.family,
      extensions: [
        AppSemanticColors(
          income: dark ? AppColors.primaryDark : AppColors.income,
          expense: AppColors.expense,
          warning: AppColors.warning,
          premium: AppColors.premium,
          premiumOutline: dark
              ? AppColors.premiumOutlineDark
              : AppColors.premiumOutlineLight,
          premiumShadow: dark
              ? AppColors.premiumShadowDark
              : AppColors.premiumShadowLight,
        ),
      ],
      colorScheme: scheme.copyWith(
        onSurface: ink,
        onSurfaceVariant: muted,
        surfaceTint: AppColors.transparent,
        surfaceContainerLow: dark ? AppColors.inputDark : AppColors.inputLight,
        surfaceContainerHighest: dark
            ? AppColors.inputDark
            : AppColors.inputLight,
        outlineVariant: dark
            ? AppColors.mutedDark.withValues(alpha: .28)
            : AppColors.inputOutlineLight,
      ),
      textTheme: text.copyWith(
        headlineLarge: text.headlineLarge?.copyWith(
          fontSize: 30,
          fontWeight: .w700,
          letterSpacing: -.8,
          fontFeatures: figures,
        ),
        headlineMedium: text.headlineMedium?.copyWith(
          fontSize: 28,
          fontWeight: .w700,
          letterSpacing: -.6,
          fontFeatures: figures,
        ),
        headlineSmall: text.headlineSmall?.copyWith(
          fontSize: 24,
          fontWeight: .w700,
          letterSpacing: -.4,
          fontFeatures: figures,
        ),
        titleLarge: text.titleLarge?.copyWith(fontSize: 20, fontWeight: .w600),
        titleMedium: text.titleMedium?.copyWith(
          fontSize: 16,
          fontWeight: .w600,
          fontFeatures: figures,
        ),
        titleSmall: text.titleSmall?.copyWith(
          fontSize: 14,
          fontWeight: .w600,
          letterSpacing: 0,
          fontFeatures: figures,
        ),
        bodyLarge: text.bodyLarge?.copyWith(
          fontSize: 16,
          fontFeatures: figures,
        ),
        bodyMedium: text.bodyMedium?.copyWith(
          fontSize: 14,
          height: 1.45,
          fontFeatures: figures,
        ),
        bodySmall: text.bodySmall?.copyWith(
          fontSize: 12,
          height: 1.4,
          color: muted,
          fontFeatures: figures,
        ),
        labelSmall: text.labelSmall?.copyWith(
          color: muted,
          fontFeatures: figures,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 2,
        shape: const CircleBorder(),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant.withValues(alpha: .45),
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        minVerticalPadding: 14,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: .circular(AppRadii.control)),
          ),
          side: WidgetStatePropertyAll(
            BorderSide(color: scheme.outlineVariant.withValues(alpha: .6)),
          ),
          textStyle: WidgetStatePropertyAll(
            text.labelLarge?.copyWith(fontWeight: .w600),
          ),
        ),
      ),
      scaffoldBackgroundColor: dark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: .circular(AppRadii.card)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        errorMaxLines: 3,
        fillColor: dark ? AppColors.inputDark : AppColors.inputLight,
        border: OutlineInputBorder(
          borderRadius: .circular(AppRadii.control),
          borderSide: BorderSide.none,
        ),
        contentPadding: const .symmetric(horizontal: 16, vertical: 16),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const .symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppRadii.control),
          ),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const .symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppRadii.control),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primary.withValues(alpha: .12),
        elevation: 0,
        height: 72,
        labelTextStyle: WidgetStatePropertyAll(
          text.labelSmall?.copyWith(fontWeight: .w600, color: ink),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(showDragHandle: true),
      snackBarTheme: SnackBarThemeData(
        behavior: .floating,
        backgroundColor: scheme.surface,
        contentTextStyle: text.bodyMedium?.copyWith(color: ink),
        actionTextColor: scheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.control),
        ),
      ),
    );
  }
}
