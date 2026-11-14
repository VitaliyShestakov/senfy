import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_dependencies.dart';
import 'package:senfy/app/config/app_build_configuration.dart';
import 'package:senfy/app/diagnostics/app_bloc_observer.dart';
import 'package:senfy/app/diagnostics/app_error_handlers.dart';
import 'package:senfy/app/diagnostics/developer_app_logger.dart';
import 'package:senfy/app/security/firebase_app_check_bootstrap.dart';
import 'package:senfy/app/senfy_app.dart';
import 'package:senfy/app/telemetry/firebase_telemetry.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/telemetry/app_crash_reporter.dart';
import 'package:senfy/shared/theme/foundations/font_licenses.dart';

/// Initializes and launches one application instance in a shared error zone.
final class AppBootstrap {
  AppBootstrap._();

  static const _fallbackLogger = DeveloperAppLogger(
    minimumLevel: .warning,
    consoleOutput: false,
  );

  AppLogger _logger = _fallbackLogger;
  AppCrashReporter _crashReporter = const NoopAppCrashReporter();
  late final FirebaseTelemetry _telemetry;
  late final AppDependencies _dependencies;
  late final AppLanguage _initialLanguage;

  static Future<void> run() async {
    AppBootstrap? application;

    void handleError(Object error, StackTrace stackTrace) {
      final current = application;
      if (current != null) {
        current._onUnhandledError(error, stackTrace);
        return;
      }
      _fallbackLogger.log(
        .error,
        'Application construction failed',
        source: .zone,
        error: error,
        stackTrace: stackTrace,
      );
    }

    await runZonedGuarded<Future<void>>(() async {
      try {
        final bootstrap = AppBootstrap._();
        application = bootstrap;
        // The constructor, binding, handlers and runApp share this error zone.
        bootstrap._initialize();
        bootstrap._runApplication();
      } catch (error, stackTrace) {
        // Handle startup failures before crossing the error-zone boundary:
        // an errored Future cannot propagate to an awaiting parent error zone.
        handleError(error, stackTrace);
      }
    }, handleError);
  }

  void _initialize() {
    final configuration = AppBuildConfiguration.fromEnvironment();
    _logger = DeveloperAppLogger(
      minimumLevel: configuration.logLevel,
      consoleOutput: configuration.consoleOutput,
    );

    final appCheck = FirebaseAppCheckBootstrap(
      enabled: configuration.firebase.appCheckEnabled,
      environment: configuration.environment,
      logger: _logger,
    );
    _telemetry = FirebaseTelemetry(
      configuration: configuration.firebase,
      environment: configuration.environment,
      logger: _logger,
      prepareAppCheck: appCheck.prepare,
      initializeAppCheck: appCheck.initialize,
    );
    _crashReporter = _telemetry;

    AppErrorHandlers(
      _logger,
      environment: configuration.environment,
      crashReporter: _crashReporter,
    ).install();
    Bloc.observer = AppBlocObserver(_logger, analytics: _telemetry);

    final binding = WidgetsFlutterBinding.ensureInitialized();
    _dependencies = AppDependencies.fromConfiguration(
      configuration,
      logger: _logger,
      initializeFirebase: _telemetry.initialize,
    );
    unawaited(_telemetry.initialize());
    _logger.log(
      .info,
      'Application bootstrap started (${configuration.environment.code})',
    );

    registerAppFontLicenses();
    FlutterNativeSplash.preserve(widgetsBinding: binding);
    _initialLanguage = AppLanguage.fromSystemCode(
      PlatformDispatcher.instance.locale.toLanguageTag(),
    );
  }

  void _runApplication() {
    runApp(
      SenfyApp(
        dependencies: _dependencies,
        initialLanguage: _initialLanguage,
        onReady: _onReady,
      ),
    );
  }

  void _onReady() {
    _logger.log(.info, 'Application startup completed');
    _telemetry.appReady();
    FlutterNativeSplash.remove();

    unawaited(_initializeAdvertising());
  }

  Future<void> _initializeAdvertising() async {
    try {
      // Reuse the Firebase startup future after the first resolved UI frame.
      await _telemetry.initialize();
    } catch (error, stackTrace) {
      _logger.log(
        .warning,
        'Firebase startup failed before AdMob initialization',
        error: error,
        stackTrace: stackTrace,
      );
    }

    await _dependencies.advertising.start();
  }

  void _onUnhandledError(Object error, StackTrace stackTrace) {
    _logger.log(
      .error,
      'Unhandled guarded-zone error',
      source: .zone,
      error: error,
      stackTrace: stackTrace,
    );
    _crashReporter.recordError(error, stackTrace, source: .zone);
  }
}
