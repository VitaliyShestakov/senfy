import 'package:cashify/core/platform/feature_discovery_preferences.dart';
import 'package:cashify/core/platform/launch_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeviceLaunchPreferences
    implements LaunchPreferences, FeatureDiscoveryPreferences {
  DeviceLaunchPreferences() : _preferences = SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;
  static const _key = 'cashify.startup_paywall_seen.v1';

  @override
  Future<bool> wasPaywallShown() async =>
      await _preferences.getBool(_key) ?? false;

  @override
  Future<void> markPaywallShown() => _preferences.setBool(_key, true);

  @override
  Future<bool> wasShown(DiscoveryFeature feature) async =>
      await _preferences.getBool(feature.preferenceKey) ?? false;

  @override
  Future<void> markShown(DiscoveryFeature feature) =>
      _preferences.setBool(feature.preferenceKey, true);
}
