import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/money.dart';

enum AppThemePreference { system, light, dark }

class AppSettings {
  const AppSettings({
    this.currency = .usd,
    this.language = .english,
    this.theme = .system,
    this.onboarded = false,
  });

  final Currency currency;
  final AppLanguage language;
  final AppThemePreference theme;
  final bool onboarded;

  AppSettings copyWith({
    Currency? currency,
    AppLanguage? language,
    AppThemePreference? theme,
    bool? onboarded,
  }) => .new(
    currency: currency ?? this.currency,
    language: language ?? this.language,
    theme: theme ?? this.theme,
    onboarded: onboarded ?? this.onboarded,
  );
}
