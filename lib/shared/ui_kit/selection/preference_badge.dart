import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/money.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/presentation/preferences/currency_visuals.dart';
import 'package:cashify/shared/presentation/preferences/language_visuals.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/layout/icon_badge.dart';
import 'package:flutter/material.dart';

class AppLanguageBadge extends StatelessWidget {
  const AppLanguageBadge({super.key, required this.language});

  final AppLanguage language;

  @override
  Widget build(BuildContext context) => AppIconBadge(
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
  Widget build(BuildContext context) => AppIconBadge(
    child: Text(
      currency.flag,
      textScaler: TextScaler.noScaling,
      style: const TextStyle(fontSize: 24, height: 1),
    ),
  );
}

class AppPreferenceIconBadge extends StatelessWidget {
  const AppPreferenceIconBadge({super.key, required this.icon, this.color});

  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) => AppIconBadge(
    child: Icon(
      icon,
      size: AppSizes.icon,
      color: color ?? context.colorScheme.primary,
    ),
  );
}
