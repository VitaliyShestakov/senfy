import 'package:flutter/material.dart';

import '../../core/app_language.dart';
import '../../core/money.dart';
import '../localization.dart';
import '../ui_kit/preference_badge.dart';
import '../ui_kit/preference_dropdown.dart';
import '../ui_kit/preference_option.dart';

class LanguagePreferenceDropdown extends StatelessWidget {
  const LanguagePreferenceDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final AppLanguage value;
  final ValueChanged<AppLanguage>? onChanged;

  @override
  Widget build(BuildContext context) => AppPreferenceDropdown<AppLanguage>(
    label: context.l10n.language,
    value: value,
    onChanged: onChanged,
    options: List<AppPreferenceOption<AppLanguage>>.generate(
      supportedAppLanguages.length,
      (index) {
        final language = supportedAppLanguages[index];
        return .new(
          value: language,
          title: language.label(context.l10n),
          leading: AppLanguageBadge(language: language),
        );
      },
      growable: false,
    ),
  );
}

class CurrencyPreferenceDropdown extends StatelessWidget {
  const CurrencyPreferenceDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final Currency value;
  final ValueChanged<Currency>? onChanged;

  @override
  Widget build(BuildContext context) => AppPreferenceDropdown<Currency>(
    label: label,
    value: value,
    onChanged: onChanged,
    options: List<AppPreferenceOption<Currency>>.generate(
      Currency.values.length,
      (index) {
        final currency = Currency.values[index];
        return .new(
          value: currency,
          title: '${currency.code}  ${currency.symbol}',
          leading: AppCurrencyBadge(currency: currency),
        );
      },
      growable: false,
    ),
  );
}
