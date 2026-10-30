import 'package:shared_preferences/shared_preferences.dart';

import '../domain/interstitial_advertising.dart';

/// Device-only presentation state; never part of financial backup data.
class SharedPreferencesAdvertisingFrequency
    implements AdvertisingFrequencyStore {
  SharedPreferencesAdvertisingFrequency() : _preferences = .new();

  static const _phaseKey = 'cashify.advertising.operation_phase.v1';
  final SharedPreferencesAsync _preferences;

  @override
  Future<int> readPhase() async => await _preferences.getInt(_phaseKey) ?? 0;

  @override
  Future<void> writePhase(int phase) => _preferences.setInt(_phaseKey, phase);
}
