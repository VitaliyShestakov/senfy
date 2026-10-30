import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'app/advertising/google_mobile_ads_bootstrap.dart';
import 'app/app_dependencies.dart';
import 'app/cashify_app.dart';
import 'app/config/app_build_configuration.dart';
import 'app/diagnostics/app_bloc_observer.dart';
import 'app/diagnostics/app_error_handlers.dart';
import 'app/diagnostics/developer_app_logger.dart';
import 'app/telemetry/firebase_telemetry.dart';
import 'core/app_language.dart';
import 'core/diagnostics/app_logger.dart';
import 'core/telemetry/app_crash_reporter.dart';
import 'shared/theme/font_licenses.dart';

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
      final telemetry = FirebaseTelemetry(
        configuration: configuration.firebase,
        environment: configuration.environment,
        logger: logger,
      );
      final advertising = GoogleMobileAdsBootstrap(
        configuration: configuration.admob,
        logger: logger,
      );
      crashReporter = telemetry;
      AppErrorHandlers(logger, crashReporter: crashReporter).install();
      Bloc.observer = AppBlocObserver(logger, analytics: telemetry);
      final binding = WidgetsFlutterBinding.ensureInitialized();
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
          dependencies: AppDependencies.fromConfiguration(
            configuration,
            logger: logger,
          ),
          initialLanguage: language,
          onReady: () {
            logger.log(.info, 'Application startup completed');
            telemetry.appReady();
            FlutterNativeSplash.remove();
            unawaited(_initializeAdvertising(telemetry, advertising, logger));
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
  GoogleMobileAdsBootstrap advertising,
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
  await advertising.initialize();
}
