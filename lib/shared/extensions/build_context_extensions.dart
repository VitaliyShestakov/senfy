import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/l10n/generated/app_localizations.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

extension AppBuildContext on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  ColorScheme get colorScheme => theme.colorScheme;

  AppSemanticColors get colors => theme.extension<AppSemanticColors>()!;

  AppLocalizations get l10n => AppLocalizations.of(this);

  Locale get locale => Localizations.localeOf(this);

  String get localeName => appLanguage.formattingLocale;

  AppLanguage get appLanguage =>
      AppLanguage.fromSystemCode(locale.toLanguageTag());

  bool get isDark => theme.brightness == .dark;

  Size get screenSize => MediaQuery.sizeOf(this);

  TextScaler get textScaler => MediaQuery.textScalerOf(this);

  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);
}
