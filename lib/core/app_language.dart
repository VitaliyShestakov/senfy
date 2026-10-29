import 'failures.dart';

enum AppLanguage {
  english(
    'en',
    'English',
  ),
  russian(
    'ru',
    'Русский',
  );

  const AppLanguage(
    this.code,
    this.nativeName,
  );

  final String code;
  final String nativeName;

  static AppLanguage fromCode(String code) => values.firstWhere(
    (language) => language.code == code,
    orElse: () => throw const DomainFailure(.settings),
  );

  static AppLanguage fromSystemCode(String code) =>
      values.where((language) => language.code == code).firstOrNull ?? .english;
}
