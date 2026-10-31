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
import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/shared/theme/foundations/font_licenses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  AppLogger logger = const DeveloperAppLogger(
    minimumLevel: .warning,
    consoleOutput: true,
  );
  AppCrashReporter crashReporter = const NoopAppCrashReporter();

  runZonedGuarded<void>(
    () {
      final configuration = AppBuildConfiguration.fromEnvironment();
      logger = DeveloperAppLogger(
        minimumLevel: configuration.logLevel,
        consoleOutput: configuration.consoleOutput,
      );
      final appCheck = FirebaseAppCheckBootstrap(
        enabled: configuration.firebase.appCheckEnabled,
        logger: logger,
      );
      final telemetry = FirebaseTelemetry(
        configuration: configuration.firebase,
        environment: configuration.environment,
        logger: logger,
        prepareAppCheck: appCheck.prepare,
        initializeAppCheck: appCheck.initialize,
      );
      crashReporter = telemetry;
      AppErrorHandlers(logger, crashReporter: crashReporter).install();
      Bloc.observer = AppBlocObserver(logger, analytics: telemetry);
      final binding = WidgetsFlutterBinding.ensureInitialized();
      final dependencies = AppDependencies.fromConfiguration(
        configuration,
        logger: logger,
        initializeFirebase: telemetry.initialize,
      );
      unawaited(telemetry.initialize());
      logger.log(
        .info,
        'Application bootstrap started (${configuration.environment.code})',
      );
      registerAppFontLicenses();
      FlutterNativeSplash.preserve(widgetsBinding: binding);
      final language = AppLanguage.fromSystemCode(
        PlatformDispatcher.instance.locale.languageCode,
      );
      runApp(
        CashifyApp(
          dependencies: dependencies,
          initialLanguage: language,
          onReady: () {
            logger.log(.info, 'Application startup completed');
            telemetry.appReady();
            FlutterNativeSplash.remove();
            unawaited(
              _initializeAdvertising(
                telemetry,
                dependencies.advertising,
                logger,
              ),
            );
          },
        ),
      );
    },
    (error, stackTrace) {
      logger.log(
        .error,
        'Unhandled guarded-zone error',
        source: .zone,
        error: error,
        stackTrace: stackTrace,
      );
      crashReporter.recordError(error, stackTrace, source: .zone);
    },
  );
}

Future<void> _initializeAdvertising(
  FirebaseTelemetry telemetry,
  InterstitialAdvertising advertising,
  AppLogger logger,
) async {
  try {
    // Reuse the Firebase startup future after the first resolved UI frame.
    await telemetry.initialize();
  } catch (error, stackTrace) {
    logger.log(
      .warning,
      'Firebase startup failed before AdMob initialization',
      error: error,
      stackTrace: stackTrace,
    );
  }
  await advertising.start();
}
