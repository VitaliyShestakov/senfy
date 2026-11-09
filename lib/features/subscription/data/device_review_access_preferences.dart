import 'package:senfy/core/app_environment.dart';
import 'package:senfy/features/subscription/domain/review_access.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeviceReviewAccessPreferences implements ReviewAccessPreferences {
  DeviceReviewAccessPreferences({required AppEnvironment environment})
    : _key = 'senfy.review_access.local.${environment.code}';

  static const _readTimeout = Duration(seconds: 3);

  final String _key;
  final _preferences = SharedPreferencesAsync();

  @override
  Future<String?> readCode() =>
      _preferences.getString(_key).timeout(_readTimeout);

  @override
  Future<void> saveCode(String code) => _preferences.setString(_key, code);

  @override
  Future<void> clearCode() => _preferences.remove(_key);
}
