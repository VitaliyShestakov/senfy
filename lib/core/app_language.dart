enum AppLanguage {
  english('en'),
  croatian('hr'),
  french('fr'),
  german('de'),
  greek('el'),
  italian('it'),
  malay('ms'),
  norwegianBokmal('nb'),
  polish('pl'),
  portuguese('pt'),
  russian('ru'),
  simplifiedChinese('zh'),
  spanish('es'),
  turkish('tr'),
  ukrainian('uk'),
  japanese('ja'),
  korean('ko'),
  traditionalChinese(
    'zh-Hant',
    languageCode: 'zh',
    scriptCode: 'Hant',
    formattingLocale: 'zh_TW',
  ),
  dutch('nl'),
  swedish('sv'),
  danish('da'),
  czech('cs'),
  romanian('ro'),
  indonesian('id'),
  vietnamese('vi'),
  thai('th'),
  hindi('hi'),
  arabic('ar'),
  hebrew('he'),
  hungarian('hu'),
  finnish('fi'),
  slovak('sk'),
  slovenian('sl');

  const AppLanguage(
    this.code, {
    String? languageCode,
    this.scriptCode,
    String? formattingLocale,
  }) : languageCode = languageCode ?? code,
       formattingLocale = formattingLocale ?? code;

  static const _legacyNorwegianCode = 'no';
  static const _legacyHebrewCode = 'iw';
  static const _traditionalChineseRegions = <String>{'tw', 'hk', 'mo'};

  final String code;
  final String languageCode;
  final String? scriptCode;
  final String formattingLocale;

  static AppLanguage fromCode(String code) => values.firstWhere(
    (language) => language.code == code,
    // A removed interface language must not block access to financial data.
    orElse: () => .english,
  );

  static AppLanguage fromSystemCode(String code) {
    final subtags = code.toLowerCase().split(RegExp('[-_]'));
    final languageCode = subtags.first;
    if (languageCode == _legacyNorwegianCode) {
      return .norwegianBokmal;
    }
    if (languageCode == _legacyHebrewCode) {
      return .hebrew;
    }
    if (languageCode == simplifiedChinese.languageCode) {
      final script = subtags.where((part) => part.length == 4).firstOrNull;
      if (script != null) {
        return script == traditionalChinese.scriptCode?.toLowerCase()
            ? .traditionalChinese
            : .simplifiedChinese;
      }
      return subtags.any(_traditionalChineseRegions.contains)
          ? .traditionalChinese
          : .simplifiedChinese;
    }
    return values
            .where((language) => language.languageCode == languageCode)
            .firstOrNull ??
        .english;
  }
}
