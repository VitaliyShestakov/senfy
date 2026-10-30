enum AdDeliveryMode { test, production }

enum AdvertisingPrivacyOptions { unknown, notRequired, required }

enum AdvertisingPrivacyResult { completed, notRequired, unavailable, failed }

abstract interface class InterstitialAdvertising {
  AdvertisingPrivacyOptions get privacyOptions;

  Stream<AdvertisingPrivacyOptions> watchPrivacyOptions();

  Future<void> start();

  Future<void> afterOperationCreated({required bool Function() canPresent});

  Future<AdvertisingPrivacyResult> showPrivacyOptions({
    required bool Function() canPresent,
  });

  Future<void> close();
}

abstract interface class AdvertisingFrequencyStore {
  Future<int> readPhase();

  Future<void> writePhase(int phase);
}

abstract final class InterstitialFrequency {
  static const operationsPerAd = 3;

  static int advance(int phase) =>
      ((phase < 0 ? 0 : phase) + 1) % operationsPerAd;
}

/// Keeps previews and existing fixtures free of ads and platform calls.
class DisabledInterstitialAdvertising implements InterstitialAdvertising {
  const DisabledInterstitialAdvertising();

  @override
  AdvertisingPrivacyOptions get privacyOptions => .notRequired;

  @override
  Stream<AdvertisingPrivacyOptions> watchPrivacyOptions() => const .empty();

  @override
  Future<void> start() async {}

  @override
  Future<void> afterOperationCreated({
    required bool Function() canPresent,
  }) async {}

  @override
  Future<AdvertisingPrivacyResult> showPrivacyOptions({
    required bool Function() canPresent,
  }) async => .unavailable;

  @override
  Future<void> close() async {}
}
