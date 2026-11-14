import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/core/calendar.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/backup/bloc/companion_backup_event.dart';
import 'package:senfy/features/companion/presentation/backup/bloc/companion_backup_state.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

export 'package:senfy/features/companion/presentation/backup/bloc/companion_backup_event.dart';
export 'package:senfy/features/companion/presentation/backup/bloc/companion_backup_state.dart';

class CompanionBackupBloc
    extends Bloc<CompanionBackupEvent, CompanionBackupState> {
  CompanionBackupBloc({
    required this.repository,
    required this.backups,
    required this.access,
    required this.now,
  }) : super(const CompanionBackupState()) {
    on<CompanionBackupExported>(_onExported);
    on<CompanionBackupPicked>(_onPicked);
    on<CompanionBackupConfirmed>(_onConfirmed);
    on<CompanionBackupCancelled>(_onCancelled);
  }

  final CompanionRepository repository;
  final CompanionBackupRepository backups;
  final PremiumAccessPolicy access;
  final CompanionClock now;

  Future<void> _onExported(
    CompanionBackupExported event,
    Emitter<CompanionBackupState> emit,
  ) async {
    if (state.status == .busy || state.candidate != null) {
      return;
    }
    emit(const CompanionBackupState(status: .busy));
    try {
      final progress = await repository.read();
      final today = dateKey(now());
      final snapshot = progress.copyWith(
        journey: progress.journey.copyWith(
          backupDays: <String>{...progress.journey.backupDays, today},
        ),
      );
      final saved = await backups.save(snapshot);
      if (saved) {
        await repository.update(
          (current) => current.copyWith(
            journey: current.journey.copyWith(
              backupDays: <String>{...current.journey.backupDays, today},
            ),
          ),
        );
      }
      if (!emit.isDone) {
        emit(CompanionBackupState(status: saved ? .exported : .idle));
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          CompanionBackupState(
            status: .failed,
            error: error is DomainFailure
                ? error
                : const DomainFailure(.storage),
          ),
        );
      }
    }
  }

  Future<void> _onPicked(
    CompanionBackupPicked event,
    Emitter<CompanionBackupState> emit,
  ) async {
    if (state.status == .busy || state.candidate != null) {
      return;
    }
    emit(const CompanionBackupState(status: .busy));
    try {
      final candidate = await backups.pick();
      if (!emit.isDone) {
        emit(CompanionBackupState(candidate: candidate));
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          CompanionBackupState(
            status: .failed,
            error: error is DomainFailure
                ? error
                : const DomainFailure(.storage),
          ),
        );
      }
    }
  }

  Future<void> _onConfirmed(
    CompanionBackupConfirmed event,
    Emitter<CompanionBackupState> emit,
  ) async {
    final candidate = state.candidate;
    if (candidate == null || state.status == .busy) {
      return;
    }
    emit(const CompanionBackupState(status: .busy));
    try {
      final premium = access.currentStatus();
      await repository.restore(
        premium == .free || premium == .expired
            ? candidate.withoutPremiumDecor()
            : candidate,
      );
      if (!emit.isDone) {
        emit(const CompanionBackupState(status: .restored));
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          CompanionBackupState(
            status: .failed,
            error: error is DomainFailure
                ? error
                : const DomainFailure(.storage),
          ),
        );
      }
    }
  }

  void _onCancelled(
    CompanionBackupCancelled event,
    Emitter<CompanionBackupState> emit,
  ) {
    if (state.status != .busy) {
      emit(const CompanionBackupState());
    }
  }
}
