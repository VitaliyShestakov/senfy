import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:senfy/app/config/firebase_configuration.dart';
import 'package:senfy/app/diagnostics/safe_error_description.dart';
import 'package:senfy/core/app_environment.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/telemetry/app_analytics.dart';
import 'package:senfy/core/telemetry/app_crash_reporter.dart';

/// Optional telemetry must never block the financial database or throw into
/// global error handlers when Firebase itself is unavailable.
class FirebaseTelemetry implements AppAnalytics, AppCrashReporter {
  FirebaseTelemetry({
    required this.configuration,
    required this.environment,
    required this.logger,
    required this.prepareAppCheck,
    required this.initializeAppCheck,
  });

  static const _startupTimeout = Duration(seconds: 10);

  final FirebaseConfiguration configuration;
  final AppEnvironment environment;
  final AppLogger logger;
  final Future<void> Function() prepareAppCheck;
  final Future<void> Function() initializeAppCheck;
  Future<void>? _initializing;
  FirebaseAnalytics? _analytics;
  FirebaseCrashlytics? _crashlytics;
  AppScreen? _lastScreen;

  Future<void> initialize() => _initializing ??= _initialize();

  Future<void> _initialize() async {
    if (kIsWeb ||
        (defaultTargetPlatform != .android && defaultTargetPlatform != .iOS)) {
      return;
    }
    await _runStartupStep('App Check preparation failed', prepareAppCheck);
    try {
      await Firebase.initializeApp().timeout(_startupTimeout);
    } catch (error, stackTrace) {
      _logFailure('Firebase initialization failed', error, stackTrace);
      return;
    }
    // Install crash reporting before optional App Check and analytics so their
    // failures cannot prevent later startup errors from being reported.
    await _configureCrashlytics();
    await _runStartupStep('App Check setup failed', initializeAppCheck);
    await _configureAnalytics();
    logger.log(.info, 'Firebase initialization completed');
  }

  Future<void> _runStartupStep(
    String failureMessage,
    Future<void> Function() action,
  ) async {
    try {
      await action().timeout(_startupTimeout);
    } catch (error, stackTrace) {
      _logFailure(failureMessage, error, stackTrace);
    }
  }

  Future<void> _configureAnalytics() async {
    try {
      final analytics = FirebaseAnalytics.instance;
      await analytics
          .setConsent(
            analyticsStorageConsentGranted: configuration.analyticsEnabled,
            adStorageConsentGranted: false,
            adUserDataConsentGranted: false,
            adPersonalizationSignalsConsentGranted: false,
          )
          .timeout(_startupTimeout);
      await analytics
          .setAnalyticsCollectionEnabled(configuration.analyticsEnabled)
          .timeout(_startupTimeout);
      if (configuration.analyticsEnabled) {
        await analytics
            .setDefaultEventParameters(<String, Object?>{
              'app_environment': environment.code,
            })
            .timeout(_startupTimeout);
        _analytics = analytics;
      }
    } catch (error, stackTrace) {
      _logFailure('Firebase Analytics setup failed', error, stackTrace);
    }
  }

  Future<void> _configureCrashlytics() async {
    try {
      final crashlytics = FirebaseCrashlytics.instance;
      await crashlytics
          .setCrashlyticsCollectionEnabled(configuration.crashlyticsEnabled)
          .timeout(_startupTimeout);
      if (configuration.crashlyticsEnabled) {
        await crashlytics
            .setCustomKey('app_environment', environment.code)
            .timeout(_startupTimeout);
        _crashlytics = crashlytics;
      }
    } catch (error, stackTrace) {
      _logFailure('Firebase Crashlytics setup failed', error, stackTrace);
    }
  }

  @override
  void screenViewed(AppScreen screen) {
    if (_lastScreen == screen) {
      return;
    }
    _lastScreen = screen;
    unawaited(
      _withAnalytics(
        (analytics) => analytics.logScreenView(
          screenName: screen.code,
          screenClass: 'Senfy',
        ),
      ),
    );
  }

  @override
  void appReady() {
    unawaited(
      _withAnalytics((analytics) => analytics.logEvent(name: 'app_ready')),
    );
  }

  Future<void> _withAnalytics(
    Future<void> Function(FirebaseAnalytics analytics) action,
  ) async {
    final initializing = _initializing;
    if (initializing == null) {
      return;
    }
    try {
      await initializing;
      final analytics = _analytics;
      if (analytics == null) {
        return;
      }
      await action(analytics);
    } catch (error, stackTrace) {
      _logFailure('Firebase Analytics event failed', error, stackTrace);
    }
  }

  @override
  void recordError(
    Object error,
    StackTrace? stackTrace, {
    required AppLogSource source,
    bool fatal = true,
  }) {
    // Sanitize immediately; never retain or serialize raw exception payloads.
    final description = safeErrorDescription(error);
    unawaited(_recordError(description, stackTrace, source, fatal));
  }

  Future<void> _recordError(
    String description,
    StackTrace? stackTrace,
    AppLogSource source,
    bool fatal,
  ) async {
    final initializing = _initializing;
    if (initializing == null) {
      return;
    }
    try {
      await initializing;
      final crashlytics = _crashlytics;
      if (crashlytics == null) {
        return;
      }
      await crashlytics.recordError(
        description,
        stackTrace,
        reason: source.channel,
        fatal: fatal,
        printDetails: false,
      );
    } catch (error, stackTrace) {
      _logFailure('Firebase Crashlytics report failed', error, stackTrace);
    }
  }

  void _logFailure(String message, Object error, StackTrace stackTrace) {
    logger.log(.warning, message, error: error, stackTrace: stackTrace);
  }
}
