import 'package:flutter/foundation.dart';

import '../../../core/failures.dart';
import '../domain/subscription.dart';

class RevenueCatConfiguration {
  static const _testStoreCode = 'testStore';
  static const _storeCode = 'store';

  const RevenueCatConfiguration({
    required this.environment,
    required this.apiKey,
    required this.supported,
    required this.debug,
    this.validEnvironment = true,
  });

  factory RevenueCatConfiguration.fromEnvironment() {
    const configuredEnvironment = String.fromEnvironment(
      'REVENUECAT_ENVIRONMENT',
    );
    final environment = switch (configuredEnvironment) {
      _testStoreCode => BillingEnvironment.testStore,
      _storeCode => BillingEnvironment.store,
      _ => kDebugMode ? BillingEnvironment.testStore : BillingEnvironment.store,
    };
    final supported =
        !kIsWeb &&
        (defaultTargetPlatform == .iOS || defaultTargetPlatform == .android);
    final apiKey = switch (environment) {
      .testStore => const String.fromEnvironment(
        'REVENUECAT_TEST_API_KEY',
        defaultValue: 'test_wgpOomFCqsCdlWoZPYKuuBqvxNb',
      ),
      .store => switch (defaultTargetPlatform) {
        .iOS => const String.fromEnvironment('REVENUECAT_IOS_API_KEY'),
        .android => const String.fromEnvironment('REVENUECAT_ANDROID_API_KEY'),
        _ => '',
      },
    };
    return .new(
      environment: environment,
      apiKey: apiKey,
      supported: supported,
      debug: kDebugMode,
      validEnvironment:
          configuredEnvironment.isEmpty ||
          configuredEnvironment == _testStoreCode ||
          configuredEnvironment == _storeCode,
    );
  }

  final BillingEnvironment environment;
  final String apiKey;
  final bool supported;
  final bool debug;
  final bool validEnvironment;

  void validate() {
    if (!supported) {
      throw const DomainFailure(.subscriptionUnsupported);
    }
    final expectedPrefix = switch (environment) {
      .testStore => 'test_',
      .store => defaultTargetPlatform == .iOS ? 'appl_' : 'goog_',
    };
    if (!validEnvironment ||
        apiKey.trim() != apiKey ||
        !apiKey.startsWith(expectedPrefix) ||
        apiKey.length <= expectedPrefix.length ||
        (environment == .testStore && !debug)) {
      throw const DomainFailure(.subscriptionConfiguration);
    }
  }
}
