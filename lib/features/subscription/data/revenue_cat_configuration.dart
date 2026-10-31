import 'package:cashify/core/app_environment.dart';
import 'package:cashify/core/failures.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:flutter/foundation.dart';

class RevenueCatConfiguration {
  const RevenueCatConfiguration({
    required this.environment,
    required this.apiKey,
    required this.supported,
    required this.debug,
    this.validEnvironment = true,
  });

  factory RevenueCatConfiguration.fromBuildSettings({
    required AppEnvironment appEnvironment,
    required BillingEnvironment environment,
    required String testApiKey,
    required String iosApiKey,
    required String androidApiKey,
    bool validEnvironment = true,
  }) {
    final supported =
        !kIsWeb &&
        (defaultTargetPlatform == .iOS || defaultTargetPlatform == .android);
    final apiKey = switch (environment) {
      .testStore => testApiKey,
      .store => switch (defaultTargetPlatform) {
        .iOS => iosApiKey,
        .android => androidApiKey,
        _ => '',
      },
    };
    return .new(
      environment: environment,
      apiKey: apiKey,
      supported: supported,
      debug: kDebugMode && appEnvironment == .dev,
      validEnvironment: validEnvironment,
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
