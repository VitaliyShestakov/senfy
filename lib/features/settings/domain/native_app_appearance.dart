import 'package:senfy/features/settings/domain/app_settings.dart';

abstract interface class NativeAppAppearance {
  Future<void> setTheme(AppThemePreference preference);
}

class NoopNativeAppAppearance implements NativeAppAppearance {
  const NoopNativeAppAppearance();

  @override
  Future<void> setTheme(AppThemePreference preference) async {}
}
