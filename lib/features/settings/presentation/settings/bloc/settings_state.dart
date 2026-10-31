import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/settings/domain/settings_information.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:cashify/shared/presentation/operation_status.dart';

final class SettingsState implements AppFailureState {
  const SettingsState({
    required this.ledger,
    this.pendingRestore,
    this.status = .idle,
    this.error,
    this.effect,
    this.advertisingPrivacy = .unknown,
    this.appVersion,
  });

  final Ledger ledger;
  final Ledger? pendingRestore;
  final OperationStatus status;
  @override
  final DomainFailure? error;
  final PresentationEffect? effect;
  final AdvertisingPrivacyOptions advertisingPrivacy;
  final AppVersion? appVersion;

  bool get busy => status == .submitting;

  SettingsState copyWith({
    Ledger? ledger,
    Ledger? pendingRestore,
    bool clearPendingRestore = false,
    OperationStatus? status,
    DomainFailure? error,
    bool clearError = false,
    PresentationEffect? effect,
    bool clearEffect = false,
    AdvertisingPrivacyOptions? advertisingPrivacy,
    AppVersion? appVersion,
  }) => .new(
    ledger: ledger ?? this.ledger,
    pendingRestore: clearPendingRestore
        ? null
        : pendingRestore ?? this.pendingRestore,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
    effect: clearEffect ? null : effect ?? this.effect,
    advertisingPrivacy: advertisingPrivacy ?? this.advertisingPrivacy,
    appVersion: appVersion ?? this.appVersion,
  );
}
