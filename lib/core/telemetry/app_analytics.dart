enum AppScreen {
  onboarding('onboarding'),
  overview('overview'),
  history('history'),
  analytics('analytics'),
  settings('settings'),
  startupPaywall('startup_paywall'),
  startupFailure('startup_failure');

  const AppScreen(this.code);

  final String code;
}

abstract interface class AppAnalytics {
  void screenViewed(AppScreen screen);

  void appReady();
}

class NoopAppAnalytics implements AppAnalytics {
  const NoopAppAnalytics();

  @override
  void screenViewed(AppScreen screen) {}

  @override
  void appReady() {}
}
