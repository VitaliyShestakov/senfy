import 'dart:async';

import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Installs the provider after Firebase Core and before Auth/Firestore use.
/// Enforcement remains a separate Firebase Console setting.
class FirebaseAppCheckBootstrap {
  FirebaseAppCheckBootstrap({required this.enabled, required this.logger});

  static const _timeout = Duration(seconds: 10);
  static const _control = MethodChannel('cashify/firebase_app_check');

  final bool enabled;
  final AppLogger logger;
  Future<void>? _preparing;
  Future<void>? _initializing;

  Future<void> prepare() => _preparing ??= _prepare();

  Future<void> _prepare() async {
    if (enabled || kIsWeb || defaultTargetPlatform != .iOS) {
      return;
    }
    // The iOS plugin installs DeviceCheck by default during registration.
    // Replace its factory before Firebase Core creates the default app.
    try {
      await _control.invokeMethod<void>('disable').timeout(_timeout);
    } catch (_) {
      _logFailure('disable', 'native-configuration-unavailable');
    }
  }

  Future<void> initialize() => _initializing ??= _initialize();

  Future<void> _initialize() async {
    if (!enabled) {
      logger.log(.info, 'Firebase App Check disabled by configuration');
      return;
    }
    if (kIsWeb ||
        (defaultTargetPlatform != .android && defaultTargetPlatform != .iOS)) {
      return;
    }
    try {
      final appCheck = FirebaseAppCheck.instance;
      // Build mode controls providers. A dev env must not make profile/release
      // use debug attestation or embed a reusable debug secret in the binary.
      await appCheck
          .activate(
            providerAndroid: kDebugMode
                ? const AndroidDebugProvider()
                : const AndroidPlayIntegrityProvider(),
            providerApple: kDebugMode
                ? const AppleDebugProvider()
                : const AppleAppAttestWithDeviceCheckFallbackProvider(),
          )
          .timeout(_timeout);
      logger.log(
        .info,
        'Firebase App Check activated (${kDebugMode ? 'debug' : 'attested'})',
      );
      // SDK token refresh is enabled by default. Warm up once without delaying
      // telemetry or waiting for a network round trip before the UI is ready.
      unawaited(_warmUpToken(appCheck));
    } on FirebaseException catch (error) {
      _logFailure('activation', error.code);
    } on TimeoutException {
      _logFailure('activation', 'timeout');
    } catch (_) {
      _logFailure('activation', 'unavailable');
    }
  }

  Future<void> _warmUpToken(FirebaseAppCheck appCheck) async {
    try {
      final token = await appCheck.getToken().timeout(_timeout);
      if (token == null || token.isEmpty) {
        _logFailure('token', 'empty');
        return;
      }
      logger.log(.info, 'Firebase App Check token received');
    } on FirebaseException catch (error) {
      _logFailure('token', error.code);
    } on TimeoutException {
      _logFailure('token', 'timeout');
    } catch (_) {
      _logFailure('token', 'unavailable');
    }
  }

  void _logFailure(String operation, String code) {
    // Raw SDK errors may include tokens or request details. Native SDK debug
    // logs expose the registration secret locally; do not duplicate it here.
    logger.log(.warning, 'Firebase App Check $operation failed ($code)');
  }
}
