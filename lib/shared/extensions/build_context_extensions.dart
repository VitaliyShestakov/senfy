import 'package:flutter/material.dart';

import '../../core/app_language.dart';
import '../../l10n/generated/app_localizations.dart';
import '../theme/app_tokens.dart';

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
