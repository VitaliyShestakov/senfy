import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class SettingsEvent {
  const SettingsEvent();
}

final class SettingsInformationRequested extends SettingsEvent {
  const SettingsInformationRequested();
}

final class SettingsAdvertisingPrivacyUpdated extends SettingsEvent {
  const SettingsAdvertisingPrivacyUpdated(this.options);

  final AdvertisingPrivacyOptions options;
}

final class SettingsPrivacyOptionsRequested extends SettingsEvent {
  const SettingsPrivacyOptionsRequested({required this.canPresent});

  final bool Function() canPresent;
}

final class SettingsLedgerUpdated extends SettingsEvent {
  const SettingsLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class SettingsLanguageSelected extends SettingsEvent {
  const SettingsLanguageSelected(this.language);

  final AppLanguage language;
}

final class SettingsThemeSelected extends SettingsEvent {
  const SettingsThemeSelected(this.theme);

  final AppThemePreference theme;
}

final class BackupExportRequested extends SettingsEvent {
  const BackupExportRequested();
}

final class BackupImportRequested extends SettingsEvent {
  const BackupImportRequested();
}

final class BackupRestoreConfirmed extends SettingsEvent {
  const BackupRestoreConfirmed(this.saveCurrent);

  final bool saveCurrent;
}

final class BackupRestoreCancelled extends SettingsEvent {
  const BackupRestoreCancelled();
}

final class SettingsEffectHandled extends SettingsEvent {
  const SettingsEffectHandled(this.id);

  final int id;
}
