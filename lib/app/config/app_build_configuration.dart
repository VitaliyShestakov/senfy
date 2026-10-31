import 'package:cashify/app/config/admob_configuration.dart';
import 'package:cashify/app/config/firebase_configuration.dart';
import 'package:cashify/app/config/legal_configuration.dart';
import 'package:cashify/core/app_environment.dart';
import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:cashify/features/subscription/data/revenue_cat_configuration.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:flutter/foundation.dart';

/// Compile-time settings are read once at the application boundary.
class AppBuildConfiguration {
  const AppBuildConfiguration({
    required this.environment,
    required this.logLevel,
    required this.consoleOutput,
    required this.revenueCat,
    required this.firebase,
    this.admob = const AdMobConfiguration(enabled: true),
    this.legal = const LegalConfiguration(),
  });

  static const _testStoreCode = 'testStore';
  static const _storeCode = 'store';

  factory AppBuildConfiguration.fromEnvironment() {
    const environmentCode = String.fromEnvironment('APP_ENVIRONMENT');
    final environment = environmentCode.isEmpty
        ? (kDebugMode ? AppEnvironment.dev : AppEnvironment.prod)
        : AppEnvironment.fromCode(environmentCode);

    const logCode = String.fromEnvironment('LOG_LEVEL');
    final logLevel = logCode.isEmpty
        ? (environment == .dev ? AppLogLevel.debug : AppLogLevel.warning)
        : AppLogLevel.values.firstWhere(
            (level) => level.name == logCode,
            orElse: () => throw StateError('Invalid LOG_LEVEL'),
          );
    const consoleCode = String.fromEnvironment('LOG_TO_CONSOLE');
    final consoleOutput = switch (consoleCode) {
      '' => !kDebugMode,
      'true' => true,
      'false' => false,
      _ => throw StateError('Invalid LOG_TO_CONSOLE'),
    };

    const billingCode = String.fromEnvironment('REVENUECAT_ENVIRONMENT');
    final billingEnvironment = switch (billingCode) {
      _testStoreCode => BillingEnvironment.testStore,
      _storeCode => BillingEnvironment.store,
      _ =>
        environment == .dev && kDebugMode
            ? BillingEnvironment.testStore
            : BillingEnvironment.store,
    };
    return .new(
      environment: environment,
      logLevel: logLevel,
      consoleOutput: consoleOutput,
      legal: const LegalConfiguration(
        privacyPolicyUrl: String.fromEnvironment('PRIVACY_POLICY_URL'),
        termsOfUseUrl: String.fromEnvironment('TERMS_OF_USE_URL'),
      ),
      admob: AdMobConfiguration(
        enabled: _readFlag(
          const String.fromEnvironment('ADMOB_ENABLED'),
          true,
          'ADMOB_ENABLED',
        ),
        deliveryMode: kDebugMode || environment == .dev ? .test : .production,
        iosInterstitialId: const String.fromEnvironment(
          'ADMOB_IOS_INTERSTITIAL_ID',
        ),
        androidInterstitialId: const String.fromEnvironment(
          'ADMOB_ANDROID_INTERSTITIAL_ID',
        ),
      ),
      firebase: FirebaseConfiguration(
        appCheckEnabled: _readFlag(
          const String.fromEnvironment('FIREBASE_APP_CHECK_ENABLED'),
          false,
          'FIREBASE_APP_CHECK_ENABLED',
        ),
        analyticsEnabled: _readFlag(
          const String.fromEnvironment('FIREBASE_ANALYTICS_ENABLED'),
          true,
          'FIREBASE_ANALYTICS_ENABLED',
        ),
        crashlyticsEnabled: _readFlag(
          const String.fromEnvironment('FIREBASE_CRASHLYTICS_ENABLED'),
          true,
          'FIREBASE_CRASHLYTICS_ENABLED',
        ),
      ),
      revenueCat: RevenueCatConfiguration.fromBuildSettings(
        appEnvironment: environment,
        environment: billingEnvironment,
        testApiKey: const String.fromEnvironment('REVENUECAT_TEST_API_KEY'),
        iosApiKey: const String.fromEnvironment('REVENUECAT_IOS_API_KEY'),
        androidApiKey: const String.fromEnvironment(
          'REVENUECAT_ANDROID_API_KEY',
        ),
        validEnvironment:
            billingCode.isEmpty ||
            billingCode == _testStoreCode ||
            billingCode == _storeCode,
      ),
    );
  }

  final AppEnvironment environment;
  final AppLogLevel logLevel;
  final bool consoleOutput;
  final RevenueCatConfiguration revenueCat;
  final FirebaseConfiguration firebase;
  final AdMobConfiguration admob;
  final LegalConfiguration legal;

  static bool _readFlag(String value, bool fallback, String key) =>
      switch (value) {
        '' => fallback,
        'true' => true,
        'false' => false,
        _ => throw StateError('Invalid $key'),
      };
}
