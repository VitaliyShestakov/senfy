import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/money.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/presentation/preferences/currency_visuals.dart';
import 'package:cashify/shared/presentation/preferences/language_visuals.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

class AppLanguageBadge extends StatelessWidget {
  const AppLanguageBadge({super.key, required this.language});

  final AppLanguage language;

  @override
  Widget build(BuildContext context) => _PreferenceBadge(
    child: Text(
      language.flag,
      textScaler: TextScaler.noScaling,
      style: const TextStyle(fontSize: 24, height: 1),
    ),
  );
}

class AppCurrencyBadge extends StatelessWidget {
  const AppCurrencyBadge({super.key, required this.currency});

  final Currency currency;

  @override
  Widget build(BuildContext context) => _PreferenceBadge(
    child: Text(
      currency.flag,
      textScaler: TextScaler.noScaling,
      style: const TextStyle(fontSize: 24, height: 1),
    ),
  );
}

class AppPreferenceIconBadge extends StatelessWidget {
  const AppPreferenceIconBadge({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) => _PreferenceBadge(
    child: Icon(icon, size: AppSizes.icon, color: context.colorScheme.primary),
  );
}

class _PreferenceBadge extends StatelessWidget {
  const _PreferenceBadge({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: AppSizes.listLeadingSize,
    height: AppSizes.listLeadingSize,
    alignment: .center,
    decoration: BoxDecoration(
      color: context.colorScheme.surfaceContainerLow,
      borderRadius: .circular(AppRadii.badge),
    ),
    child: child,
  );
}
