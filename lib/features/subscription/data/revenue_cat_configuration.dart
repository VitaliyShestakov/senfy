import 'package:flutter/foundation.dart';
import 'package:senfy/core/app_environment.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

class RevenueCatConfiguration {
  const RevenueCatConfiguration({
    required this.appEnvironment,
    required this.apiKey,
    required this.supported,
    this.reviewAppUserId = '',
  });

  factory RevenueCatConfiguration.fromBuildSettings({
    required AppEnvironment appEnvironment,
    required String testApiKey,
    required String iosApiKey,
    required String androidApiKey,
    String reviewAppUserId = '',
  }) {
    final supported =
        !kIsWeb &&
        (defaultTargetPlatform == .iOS || defaultTargetPlatform == .android);
    final apiKey = switch (appEnvironment) {
      .dev => testApiKey,
      .prod => switch (defaultTargetPlatform) {
        .iOS => iosApiKey,
        .android => androidApiKey,
        _ => '',
      },
    };
    return .new(
      appEnvironment: appEnvironment,
      apiKey: apiKey,
      supported: supported,
      reviewAppUserId: reviewAppUserId,
    );
  }

  final AppEnvironment appEnvironment;
  final String apiKey;
  final bool supported;
  final String reviewAppUserId;

  bool get reviewAccessEnabled =>
      supported &&
      appEnvironment == .prod &&
      !kIsWeb &&
      defaultTargetPlatform == .android &&
      reviewAppUserId.isNotEmpty;

  BillingEnvironment get environment => switch (appEnvironment) {
    .dev => .testStore,
    .prod => .store,
  };

  void validate() {
    if (!supported) {
      throw const DomainFailure(.subscriptionUnsupported);
    }
    if (reviewAccessEnabled &&
        !RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
        ).hasMatch(reviewAppUserId)) {
      throw const DomainFailure(.subscriptionConfiguration);
    }
    final expectedPrefix = switch (environment) {
      .testStore => 'test_',
      .store => defaultTargetPlatform == .iOS ? 'appl_' : 'goog_',
    };
    if (apiKey.trim() != apiKey ||
        !apiKey.startsWith(expectedPrefix) ||
        apiKey.length <= expectedPrefix.length) {
      throw const DomainFailure(.subscriptionConfiguration);
    }
  }
}
