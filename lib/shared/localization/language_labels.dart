import 'package:cashify/core/app_language.dart';
import 'package:cashify/l10n/generated/app_localizations.dart';

/// Offer only locales that have a generated translation catalog.
final List<AppLanguage> supportedAppLanguages = List<AppLanguage>.unmodifiable(
  AppLanguage.values.where(
    (language) => AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == language.code,
    ),
  ),
);

extension AppLanguageLabels on AppLanguage {
  String label(AppLocalizations strings) => switch (this) {
    .english => strings.languageEnglish,
    .bulgarian => strings.languageBulgarian,
    .croatian => strings.languageCroatian,
    .french => strings.languageFrench,
    .german => strings.languageGerman,
    .greek => strings.languageGreek,
    .italian => strings.languageItalian,
    .malay => strings.languageMalay,
    .norwegianBokmal => strings.languageNorwegianBokmal,
    .polish => strings.languagePolish,
    .portuguese => strings.languagePortuguese,
    .russian => strings.languageRussian,
    .simplifiedChinese => strings.languageSimplifiedChinese,
    .spanish => strings.languageSpanish,
    .turkish => strings.languageTurkish,
    .ukrainian => strings.languageUkrainian,
  };
}
