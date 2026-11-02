import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:senfy/app/config/legal_configuration.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/features/settings/domain/settings_information.dart';
import 'package:url_launcher/url_launcher.dart';

class DeviceSettingsInformation implements SettingsInformation {
  DeviceSettingsInformation({required this.legal, required this.logger});

  final LegalConfiguration legal;
  final AppLogger logger;
  Future<AppVersion?>? _version;

  Uri? _uri(SettingsLink link) {
    final value = switch (link) {
      .privacyPolicy => legal.privacyPolicyUrl,
      .termsOfUse => legal.termsOfUseUrl,
      .storeSubscriptions =>
        !kIsWeb
            ? switch (defaultTargetPlatform) {
                .iOS => 'https://apps.apple.com/account/subscriptions',
                .android =>
                  'https://play.google.com/store/account/subscriptions',
                _ => '',
              }
            : '',
    };
    final uri = Uri.tryParse(value.trim());
    return uri != null &&
            uri.scheme == 'https' &&
            uri.host.isNotEmpty &&
            uri.userInfo.isEmpty
        ? uri
        : null;
  }

  @override
  bool isConfigured(SettingsLink link) => _uri(link) != null;

  @override
  Future<AppVersion?> readVersion() => _version ??= _readVersion();

  Future<AppVersion?> _readVersion() async {
    try {
      // Flutter embeds pubspec version/build values into the installed package.
      // Also reflects --build-name/--build-number overrides without hardcoding.
      final info = await PackageInfo.fromPlatform();
      if (info.version.isEmpty) {
        return null;
      }
      return AppVersion(version: info.version, buildNumber: info.buildNumber);
    } catch (error, stackTrace) {
      logger.log(
        .warning,
        'App version could not be read',
        error: error,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  @override
  Future<bool> openLink(SettingsLink link) async {
    final uri = _uri(link);
    if (uri == null) {
      return false;
    }
    try {
      final mode = switch (link) {
        .privacyPolicy || .termsOfUse => LaunchMode.inAppWebView,
        .storeSubscriptions => LaunchMode.externalApplication,
      };
      if (mode == .inAppWebView && !await supportsLaunchMode(mode)) {
        return false;
      }

      final opened = await launchUrl(uri, mode: mode);
      if (!opened &&
          mode == .inAppWebView &&
          !kIsWeb &&
          defaultTargetPlatform == .iOS) {
        // On iOS, false means Safari was dismissed before the initial load.
        // The document was presented; actual launch and load failures throw.
        return true;
      }
      return opened;
    } catch (error, stackTrace) {
      logger.log(
        .warning,
        'Settings link could not be opened (${link.name})',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }
}
