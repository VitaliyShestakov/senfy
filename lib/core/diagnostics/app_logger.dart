enum AppLogLevel {
  debug(500),
  info(800),
  warning(900),
  error(1000);

  const AppLogLevel(this.value);

  final int value;
}

enum AppLogSource {
  app('senfy.app'),
  framework('senfy.flutter'),
  platform('senfy.platform'),
  zone('senfy.zone'),
  bloc('senfy.bloc');

  const AppLogSource(this.channel);

  final String channel;
}

abstract interface class AppLogger {
  void log(
    AppLogLevel level,
    String message, {
    AppLogSource source = .app,
    Object? error,
    StackTrace? stackTrace,
  });
}

class NoopAppLogger implements AppLogger {
  const NoopAppLogger();

  @override
  void log(
    AppLogLevel level,
    String message, {
    AppLogSource source = .app,
    Object? error,
    StackTrace? stackTrace,
  }) {}
}
