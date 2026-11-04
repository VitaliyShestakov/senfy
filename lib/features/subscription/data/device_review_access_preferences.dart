import 'package:senfy/features/subscription/domain/review_access.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeviceReviewAccessPreferences implements ReviewAccessPreferences {
  DeviceReviewAccessPreferences() : _preferences = SharedPreferencesAsync();

  static const _previousUserKey = 'senfy.review_access.previous_user_id';
  static const _activationKey = 'senfy.review_access.activation';
  static const _pendingCode = 'pending';
  static const _confirmedCode = 'confirmed';

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> readPreviousUserId() =>
      _preferences.getString(_previousUserKey);

  @override
  Future<void> savePreviousUserId(String userId) async {
    await saveActivation(.pending);
    await _preferences.setString(_previousUserKey, userId);
  }

  @override
  Future<ReviewAccessActivation> readActivation() async =>
      switch (await _preferences.getString(_activationKey)) {
        _confirmedCode => .confirmed,
        _ => .pending,
      };

  @override
  Future<void> saveActivation(ReviewAccessActivation activation) =>
      _preferences.setString(_activationKey, switch (activation) {
        .pending => _pendingCode,
        .confirmed => _confirmedCode,
      });

  @override
  Future<void> clearPreviousUserId() async {
    await _preferences.remove(_activationKey);
    await _preferences.remove(_previousUserKey);
  }
}
