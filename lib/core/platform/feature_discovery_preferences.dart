enum DiscoveryFeature {
  addTransaction('cashify.feature_discovery.navigation_tour.v1');

  const DiscoveryFeature(this.preferenceKey);

  final String preferenceKey;
}

abstract interface class FeatureDiscoveryPreferences {
  Future<bool> wasShown(DiscoveryFeature feature);

  Future<void> markShown(DiscoveryFeature feature);
}

/// Keeps previews and existing fixtures free of automatic presentation effects.
class DisabledFeatureDiscoveryPreferences
    implements FeatureDiscoveryPreferences {
  const DisabledFeatureDiscoveryPreferences();

  @override
  Future<bool> wasShown(DiscoveryFeature feature) async => true;

  @override
  Future<void> markShown(DiscoveryFeature feature) async {}
}
