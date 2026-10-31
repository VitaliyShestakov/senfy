import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:cashify/core/telemetry/app_crash_reporter.dart';
import 'package:flutter/foundation.dart';

class AppErrorHandlers {
  const AppErrorHandlers(
    this.logger, {
    this.crashReporter = const NoopAppCrashReporter(),
  });

  final AppLogger logger;
  final AppCrashReporter crashReporter;

  void install() {
    final previousFrameworkHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      logger.log(
        .error,
        'Unhandled Flutter framework error',
        source: .framework,
        error: details.exception,
        stackTrace: details.stack,
      );
      crashReporter.recordError(
        details.exception,
        details.stack,
        source: .framework,
      );
      if (kDebugMode) {
        (previousFrameworkHandler ?? FlutterError.presentError)(details);
      }
    };
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      logger.log(
        .error,
        'Unhandled root isolate error',
        source: .platform,
        error: error,
        stackTrace: stackTrace,
      );
      crashReporter.recordError(error, stackTrace, source: .platform);
      return true;
    };
  }
}
