import 'package:cashify/core/app_language.dart';

extension LanguagePreferenceVisuals on AppLanguage {
  String get flag => switch (this) {
    .russian => '🇷🇺',
    .english => '🇺🇸',
    .bulgarian => '🇧🇬',
    .croatian => '🇭🇷',
    .french => '🇫🇷',
    .german => '🇩🇪',
    .greek => '🇬🇷',
    .italian => '🇮🇹',
    .malay => '🇲🇾',
    .norwegianBokmal => '🇳🇴',
    .polish => '🇵🇱',
    .portuguese => '🇵🇹',
    .simplifiedChinese => '🇨🇳',
    .spanish => '🇪🇸',
    .turkish => '🇹🇷',
    .ukrainian => '🇺🇦',
  };
}
