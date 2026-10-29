enum AppEnvironment {
  dev('dev'),
  prod('prod');

  const AppEnvironment(this.code);

  final String code;

  static AppEnvironment fromCode(String code) => values.firstWhere(
    (environment) => environment.code == code,
    orElse: () => throw StateError('Invalid APP_ENVIRONMENT'),
  );
}
