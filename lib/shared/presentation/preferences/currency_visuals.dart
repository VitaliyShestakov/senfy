import 'package:cashify/core/money.dart';

extension CurrencyPreferenceVisuals on Currency {
  String get flag => switch (this) {
    .rub => '🇷🇺',
    .usd => '🇺🇸',
    .eur => '🇪🇺',
    .gbp => '🇬🇧',
    .cny => '🇨🇳',
    .jpy => '🇯🇵',
    .kzt => '🇰🇿',
    .byn => '🇧🇾',
    .gel => '🇬🇪',
    .amd => '🇦🇲',
    .turkishLira => '🇹🇷',
    .aed => '🇦🇪',
    .kwd => '🇰🇼',
  };
}
