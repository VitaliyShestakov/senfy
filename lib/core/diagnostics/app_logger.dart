enum AppLogLevel {
  debug(500),
  info(800),
  warning(900),
  error(1000);

  const AppLogLevel(this.value);

  final int value;
}

enum AppLogSource {
  app('cashify.app'),
  framework('cashify.flutter'),
  platform('cashify.platform'),
  zone('cashify.zone'),
  bloc('cashify.bloc');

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
