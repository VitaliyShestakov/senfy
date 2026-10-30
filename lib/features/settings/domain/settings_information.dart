enum SettingsLink { privacyPolicy, termsOfUse, storeSubscriptions }

class AppVersion {
  const AppVersion({required this.version, required this.buildNumber});

  final String version;
  final String buildNumber;

  String get display => buildNumber.isEmpty ? version : '$version+$buildNumber';
}

abstract interface class SettingsInformation {
  bool isConfigured(SettingsLink link);

  Future<AppVersion?> readVersion();

  Future<bool> openLink(SettingsLink link);
}

class UnavailableSettingsInformation implements SettingsInformation {
  const UnavailableSettingsInformation();

  @override
  bool isConfigured(SettingsLink link) => false;

  @override
  Future<AppVersion?> readVersion() async => null;

  @override
  Future<bool> openLink(SettingsLink link) async => false;
}
