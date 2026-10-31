import 'package:cashify/core/app_language.dart';
import 'package:cashify/l10n/generated/app_localizations.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

extension AppBuildContext on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  ColorScheme get colorScheme => theme.colorScheme;

  AppSemanticColors get colors => theme.extension<AppSemanticColors>()!;

  AppLocalizations get l10n => AppLocalizations.of(this);

  Locale get locale => Localizations.localeOf(this);

  String get localeName => locale.toString();

  AppLanguage get appLanguage =>
      AppLanguage.fromSystemCode(locale.languageCode);

  bool get isDark => theme.brightness == .dark;

  Size get screenSize => MediaQuery.sizeOf(this);

  TextScaler get textScaler => MediaQuery.textScalerOf(this);

  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);
}
