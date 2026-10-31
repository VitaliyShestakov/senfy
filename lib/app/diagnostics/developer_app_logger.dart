import 'dart:developer' as developer;

import 'package:cashify/app/diagnostics/safe_error_description.dart';
import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:flutter/foundation.dart';

/// Local diagnostics only. Events, states and raw exception payloads are never
/// serialized: storage/plugin exceptions can contain financial data or keys.
class DeveloperAppLogger implements AppLogger {
  const DeveloperAppLogger({
    required this.minimumLevel,
    required this.consoleOutput,
  });

  final AppLogLevel minimumLevel;
  final bool consoleOutput;

  @override
  void log(
    AppLogLevel level,
    String message, {
    AppLogSource source = .app,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (level.value < minimumLevel.value) {
      return;
    }
    final diagnostic = error == null ? null : safeErrorDescription(error);
    developer.log(
      message,
      name: source.channel,
      level: level.value,
      error: diagnostic,
      stackTrace: stackTrace,
    );
    if (consoleOutput) {
      final prefix = '[${level.name.toUpperCase()}] [${source.channel}]';
      final suffix = diagnostic == null ? '' : ' | $diagnostic';
      debugPrint('$prefix $message$suffix');
      if (stackTrace != null) {
        debugPrintStack(stackTrace: stackTrace, maxFrames: 50);
      }
    }
  }
}
