import 'package:cashify/core/diagnostics/app_logger.dart';

abstract interface class AppCrashReporter {
  void recordError(
    Object error,
    StackTrace? stackTrace, {
    required AppLogSource source,
    bool fatal = true,
  });
}

class NoopAppCrashReporter implements AppCrashReporter {
  const NoopAppCrashReporter();

  @override
  void recordError(
    Object error,
    StackTrace? stackTrace, {
    required AppLogSource source,
    bool fatal = true,
  }) {}
}
