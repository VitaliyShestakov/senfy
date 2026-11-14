import 'package:senfy/core/failures.dart';
import 'package:senfy/features/companion/domain/companion.dart';

enum CompanionBackupStatus { idle, busy, exported, restored, failed }

class CompanionBackupState {
  const CompanionBackupState({this.status = .idle, this.candidate, this.error});

  final CompanionBackupStatus status;
  final CompanionProgress? candidate;
  final DomainFailure? error;
}
