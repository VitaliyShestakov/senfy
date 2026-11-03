import 'package:flutter/widgets.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/l10n/generated/app_localizations.dart';

/// Offer only locales that have a generated translation catalog.
final List<AppLanguage> supportedAppLanguages = List<AppLanguage>.unmodifiable(
  AppLanguage.values.where(
    (language) => AppLocalizations.supportedLocales.contains(language.locale),
  ),
);

extension AppLanguageLabels on AppLanguage {
  Locale get locale =>
      Locale.fromSubtags(languageCode: languageCode, scriptCode: scriptCode);

  String label(AppLocalizations strings) => switch (this) {
    .english => strings.languageEnglish,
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
    .japanese => strings.languageJapanese,
    .korean => strings.languageKorean,
    .traditionalChinese => strings.languageTraditionalChinese,
    .dutch => strings.languageDutch,
    .swedish => strings.languageSwedish,
    .danish => strings.languageDanish,
    .czech => strings.languageCzech,
    .romanian => strings.languageRomanian,
    .indonesian => strings.languageIndonesian,
    .vietnamese => strings.languageVietnamese,
    .thai => strings.languageThai,
    .hindi => strings.languageHindi,
    .arabic => strings.languageArabic,
    .hebrew => strings.languageHebrew,
    .hungarian => strings.languageHungarian,
    .finnish => strings.languageFinnish,
    .slovak => strings.languageSlovak,
    .slovenian => strings.languageSlovenian,
  };
}
