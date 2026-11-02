import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/features/settings/domain/app_settings.dart';
import 'package:senfy/features/settings/domain/native_app_appearance.dart';

class PlatformNativeAppAppearance implements NativeAppAppearance {
  const PlatformNativeAppAppearance({required this.logger});

  static const _channel = MethodChannel('senfy/appearance');

  final AppLogger logger;

  @override
  Future<void> setTheme(AppThemePreference preference) async {
    if (kIsWeb ||
        (defaultTargetPlatform != .iOS && defaultTargetPlatform != .android)) {
      return;
    }

    final code = switch (preference) {
      .system => 'system',
      .light => 'light',
      .dark => 'dark',
    };
    try {
      await _channel.invokeMethod<void>('setTheme', code);
    } catch (_) {
      // Optional native styling must not prevent access to local finances.
      logger.log(
        .warning,
        'Native appearance synchronization failed',
        source: .platform,
      );
    }
  }
}
