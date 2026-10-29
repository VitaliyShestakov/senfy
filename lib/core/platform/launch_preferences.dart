abstract interface class LaunchPreferences {
  Future<bool> wasPaywallShown();

  Future<void> markPaywallShown();
}
