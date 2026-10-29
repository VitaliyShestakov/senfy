import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/presentation_effect.dart';
import '../../../ledger/domain/backup_repository.dart';
import '../../../ledger/domain/ledger.dart';
import '../../../ledger/domain/ledger_repository.dart';
import '../../../ledger/domain/use_cases.dart';
import 'settings_event.dart';
import 'settings_state.dart';

export 'settings_event.dart';
export 'settings_state.dart';

final class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required this._repository,
    required this._backups,
    required this._restore,
    required Ledger ledger,
  }) : super(SettingsState(ledger: ledger)) {
    on<SettingsLedgerUpdated>(_onSettingsLedgerUpdated);
    on<SettingsLanguageSelected>(_onSettingsLanguageSelected);
    on<SettingsThemeSelected>(_onSettingsThemeSelected);
    on<BackupExportRequested>(_onBackupExportRequested);
    on<BackupImportRequested>(_onBackupImportRequested);
    on<BackupRestoreConfirmed>(_onBackupRestoreConfirmed);
    on<BackupRestoreCancelled>(_onBackupRestoreCancelled);
    on<SettingsEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  final BackupRepository _backups;
  final RestoreBackup _restore;
  int _nextEffectId = 0;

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
}
