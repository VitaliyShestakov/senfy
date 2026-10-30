class FirebaseConfiguration {
  const FirebaseConfiguration({
    required this.analyticsEnabled,
    required this.crashlyticsEnabled,
    this.appCheckEnabled = false,
  });

  final bool analyticsEnabled;
  final bool crashlyticsEnabled;
  final bool appCheckEnabled;
}
