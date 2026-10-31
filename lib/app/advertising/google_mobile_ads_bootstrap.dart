import 'package:cashify/app/config/admob_configuration.dart';
import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Initializes the SDK only; no ad objects or ad requests are created here.
class GoogleMobileAdsBootstrap {
  GoogleMobileAdsBootstrap({required this.configuration, required this.logger});

  final AdMobConfiguration configuration;
  final AppLogger logger;
  Future<void>? _initializing;

  Future<void> initialize() => _initializing ??= _initialize();

  Future<void> _initialize() async {
    if (!configuration.enabled) {
      logger.log(.debug, 'AdMob initialization disabled by configuration');
      return;
    }
    if (kIsWeb ||
        (defaultTargetPlatform != .android && defaultTargetPlatform != .iOS)) {
      logger.log(
        .debug,
        'AdMob initialization skipped on unsupported platform',
      );
      return;
    }

    try {
      logger.log(.info, 'AdMob SDK initialization started');
      final status = await MobileAds.instance.initialize();
      final adapters = status.adapterStatuses;
      final notReady = adapters.values
          .where((adapter) => adapter.state != .ready)
          .length;
      logger.log(
        notReady == 0 && adapters.isNotEmpty ? .info : .warning,
        'AdMob SDK initialization completed '
        '(adapters: ${adapters.length}, not ready: $notReady)',
      );
      for (final entry in adapters.entries) {
        logger.log(
          .debug,
          'AdMob adapter ${entry.key}: ${entry.value.state.name} '
          '(${entry.value.latency}s)',
        );
      }
    } catch (error, stackTrace) {
      logger.log(
        .warning,
        'AdMob SDK initialization failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
