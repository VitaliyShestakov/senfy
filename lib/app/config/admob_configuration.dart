import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';

class AdMobConfiguration {
  const AdMobConfiguration({
    required this.enabled,
    this.deliveryMode = .test,
    this.iosInterstitialId = '',
    this.androidInterstitialId = '',
  });

  final bool enabled;
  final AdDeliveryMode deliveryMode;
  final String iosInterstitialId;
  final String androidInterstitialId;
}
