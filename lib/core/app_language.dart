import 'package:cashify/core/failures.dart';

enum AppLanguage {
  english('en'),
  bulgarian('bg'),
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
  ukrainian('uk');

  const AppLanguage(this.code);

  static const _legacyNorwegianCode = 'no';

  final String code;

  static AppLanguage fromCode(String code) => values.firstWhere(
    (language) => language.code == code,
    orElse: () => throw const DomainFailure(.settings),
  );

  static AppLanguage fromSystemCode(String code) {
    final languageCode = code.toLowerCase().split(RegExp('[-_]')).first;
    if (languageCode == _legacyNorwegianCode) {
      return .norwegianBokmal;
    }
    return values
            .where((language) => language.code == languageCode)
            .firstOrNull ??
        .english;
  }
}
