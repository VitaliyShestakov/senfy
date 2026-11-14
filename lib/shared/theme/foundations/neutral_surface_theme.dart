import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// Neutral form and dialog surfaces, with brand colour reserved for accents.
abstract final class AppNeutralSurfaceTheme {
  static const _fieldLight = Color(0xFFF7F8FA);
  static const _fieldDark = Color(0xFF242E38);
  static const _outlineLight = Color(0xFFE1E5EA);
  static const _outlineDark = Color(0xFF3B4753);
  static const _mutedLight = Color(0xFF727C87);

  static Color backgroundFor(Brightness brightness) =>
      brightness == .dark ? AppColors.surfaceDark : AppColors.surfaceLight;

  static ThemeData build(ThemeData base) {
    final dark = base.brightness == .dark;
    final background = backgroundFor(base.brightness);
    final field = dark ? _fieldDark : _fieldLight;
    final outline = dark ? _outlineDark : _outlineLight;
    final scheme = base.colorScheme.copyWith(
      surface: background,
      surfaceTint: AppColors.transparent,
      surfaceContainerLowest: background,
      surfaceContainerLow: field,
      surfaceContainer: field,
      surfaceContainerHigh: dark ? AppColors.inputDark : _outlineLight,
      surfaceContainerHighest: dark ? _outlineDark : _outlineLight,
      outlineVariant: outline,
      onSurfaceVariant: dark ? AppColors.mutedDark : _mutedLight,
    );
    final border = OutlineInputBorder(
      borderRadius: .circular(AppRadii.control),
      borderSide: BorderSide(color: outline),
    );
    return base.copyWith(
      colorScheme: scheme,
      dividerTheme: base.dividerTheme.copyWith(color: outline),
      datePickerTheme: base.datePickerTheme.copyWith(
        backgroundColor: background,
        surfaceTintColor: AppColors.transparent,
        headerBackgroundColor: background,
        headerForegroundColor: scheme.onSurface,
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        fillColor: field,
        border: border,
        enabledBorder: border,
        disabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: border.copyWith(
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(color: scheme.error, width: 1.5),
        ),
      ),
    );
  }
}
