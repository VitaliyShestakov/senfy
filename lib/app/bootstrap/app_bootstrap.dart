import 'dart:async';

import 'package:cashify/app/app_dependencies.dart';
import 'package:cashify/app/cashify_app.dart';
import 'package:cashify/app/config/app_build_configuration.dart';
import 'package:cashify/app/diagnostics/app_bloc_observer.dart';
import 'package:cashify/app/diagnostics/app_error_handlers.dart';
import 'package:cashify/app/diagnostics/developer_app_logger.dart';
import 'package:cashify/app/security/firebase_app_check_bootstrap.dart';
import 'package:cashify/app/telemetry/firebase_telemetry.dart';
import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:cashify/core/telemetry/app_crash_reporter.dart';
import 'package:cashify/shared/theme/foundations/font_licenses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

/// Initializes and launches one application instance in a shared error zone.
class AppBootstrap {
  AppLogger _logger = const DeveloperAppLogger(
    minimumLevel: .warning,
    consoleOutput: true,
  );
  AppCrashReporter _crashReporter = const NoopAppCrashReporter();
  late final FirebaseTelemetry _telemetry;
  late final AppDependencies _dependencies;
  late final AppLanguage _initialLanguage;

  void run() {
    runZonedGuarded<void>(_startApplication, _onUnhandledError);
  }

  void _startApplication() {
    _initialize();

    _runApplication();
  }

  void _initialize() {
    final configuration = AppBuildConfiguration.fromEnvironment();
    _logger = DeveloperAppLogger(
      minimumLevel: configuration.logLevel,
      consoleOutput: configuration.consoleOutput,
    );

    final appCheck = FirebaseAppCheckBootstrap(
      enabled: configuration.firebase.appCheckEnabled,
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

    AppErrorHandlers(_logger, crashReporter: _crashReporter).install();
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
      PlatformDispatcher.instance.locale.languageCode,
    );
  }

  void _runApplication() {
    runApp(
      CashifyApp(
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
