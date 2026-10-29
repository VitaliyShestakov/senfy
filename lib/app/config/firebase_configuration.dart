class FirebaseConfiguration {
  const FirebaseConfiguration({
    required this.analyticsEnabled,
    required this.crashlyticsEnabled,
  });

  final bool analyticsEnabled;
  final bool crashlyticsEnabled;
}
