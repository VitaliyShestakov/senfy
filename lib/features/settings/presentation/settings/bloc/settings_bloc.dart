import 'dart:async';

import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/backup_repository.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/settings/domain/settings_information.dart';
import 'package:cashify/features/settings/presentation/backup/backup_effect.dart';
import 'package:cashify/features/settings/presentation/settings/bloc/settings_event.dart';
import 'package:cashify/features/settings/presentation/settings/bloc/settings_state.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/settings/presentation/settings/bloc/settings_event.dart';
export 'package:cashify/features/settings/presentation/settings/bloc/settings_state.dart';

final class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required this._repository,
    required this._backups,
    required this._restore,
    required Ledger ledger,
    InterstitialAdvertising advertising =
        const DisabledInterstitialAdvertising(),
    this.information = const UnavailableSettingsInformation(),
  }) : _advertising = advertising,
       super(
         SettingsState(
           ledger: ledger,
           advertisingPrivacy: advertising.privacyOptions,
         ),
       ) {
    on<SettingsLedgerUpdated>(_onSettingsLedgerUpdated);
    on<SettingsLanguageSelected>(_onSettingsLanguageSelected);
    on<SettingsThemeSelected>(_onSettingsThemeSelected);
    on<BackupExportRequested>(_onBackupExportRequested);
    on<BackupImportRequested>(_onBackupImportRequested);
    on<BackupRestoreConfirmed>(_onBackupRestoreConfirmed);
    on<BackupRestoreCancelled>(_onBackupRestoreCancelled);
    on<SettingsEffectHandled>(_onEffectHandled);
    on<SettingsAdvertisingPrivacyUpdated>(_onAdvertisingPrivacyUpdated);
    on<SettingsPrivacyOptionsRequested>(_onPrivacyOptionsRequested);
    on<SettingsInformationRequested>(_onInformationRequested);
    _privacyChanges = _advertising.watchPrivacyOptions().listen((options) {
      if (!isClosed) {
        add(SettingsAdvertisingPrivacyUpdated(options));
      }
    });
    add(const SettingsInformationRequested());
  }

  final LedgerRepository _repository;
  final BackupRepository _backups;
  final RestoreBackup _restore;
  final InterstitialAdvertising _advertising;
  final SettingsInformation information;
  StreamSubscription<AdvertisingPrivacyOptions>? _privacyChanges;
  int _nextEffectId = 0;

  Future<void> _onInformationRequested(
    SettingsInformationRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final version = await information.readVersion();
    if (!emit.isDone) {
      emit(state.copyWith(appVersion: version));
    }
  }

  void _onAdvertisingPrivacyUpdated(
    SettingsAdvertisingPrivacyUpdated event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(advertisingPrivacy: event.options));
  }

  Future<void> _onPrivacyOptionsRequested(
    SettingsPrivacyOptionsRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.busy || state.advertisingPrivacy != .required) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    final result = await _advertising.showPrivacyOptions(
      canPresent: event.canPresent,
    );
    if (!emit.isDone) {
      emit(
        state.copyWith(
          status: .idle,
          effect: result == .completed || !event.canPresent()
              ? null
              : NoticeEffect(
                  ++_nextEffectId,
                  result == .notRequired
                      ? .advertisingPrivacyNotRequired
                      : .advertisingPrivacyUnavailable,
                ),
        ),
      );
    }
  }

  void _onSettingsLedgerUpdated(
    SettingsLedgerUpdated event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(ledger: event.ledger));
  }

  Future<void> _onSettingsLanguageSelected(
    SettingsLanguageSelected event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      final current = await _repository.read();
      await _repository.saveSettings(
        current.settings.copyWith(language: event.language),
      );
      if (!emit.isDone) {
        emit(state.copyWith(status: .idle));
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  Future<void> _onSettingsThemeSelected(
    SettingsThemeSelected event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      final current = await _repository.read();
      await _repository.saveSettings(
        current.settings.copyWith(theme: event.theme),
      );
      if (!emit.isDone) {
        emit(state.copyWith(status: .idle));
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  Future<void> _onBackupExportRequested(
    BackupExportRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      final saved = await _backups.save(await _repository.read());
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: .idle,
            effect: NoticeEffect(
              ++_nextEffectId,
              saved ? .backupSaved : .cancelled,
            ),
          ),
        );
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  Future<void> _onBackupImportRequested(
    BackupImportRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.busy || state.pendingRestore != null) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      final candidate = await _restore.pick();
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          status: .idle,
          pendingRestore: candidate,
          clearPendingRestore: candidate == null,
          effect: candidate == null
              ? null
              : RestoreConfirmationEffect(++_nextEffectId, candidate),
        ),
      );
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  Future<void> _onBackupRestoreConfirmed(
    BackupRestoreConfirmed event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.busy || state.pendingRestore == null) {
      return;
    }
    final candidate = state.pendingRestore!;
    emit(state.copyWith(status: .submitting, clearError: true));
    try {
      final restored = await _restore(
        candidate,
        saveCurrent: event.saveCurrent,
      );
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: .idle,
            clearPendingRestore: true,
            effect: NoticeEffect(
              ++_nextEffectId,
              restored ? .backupRestored : .cancelled,
            ),
          ),
        );
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(state.copyWith(clearPendingRestore: true));
      }
      _emitFailure(error, emit, notify: true);
    }
  }

  void _onBackupRestoreCancelled(
    BackupRestoreCancelled event,
    Emitter<SettingsState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(clearPendingRestore: true));
  }

  void _onEffectHandled(
    SettingsEffectHandled event,
    Emitter<SettingsState> emit,
  ) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<SettingsState> emit, {
    bool notify = false,
  }) {
    if (emit.isDone) {
      return;
    }
    final failure = presentationFailure(error);
    emit(
      state.copyWith(
        status: .failure,
        error: failure,
        effect: notify ? FailureEffect(++_nextEffectId, failure) : null,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _privacyChanges?.cancel();
    await super.close();
  }
}
