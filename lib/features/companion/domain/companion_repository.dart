import 'package:senfy/features/companion/domain/companion.dart';

typedef CompanionClock = DateTime Function();

abstract interface class CompanionRepository {
  Future<CompanionProgress> read();

  Stream<CompanionProgress> watch();

  /// Reads and writes in a single serialized operation, including restoration.
  Future<CompanionProgress> update(
    CompanionProgress Function(CompanionProgress current) change,
  );

  Future<CompanionProgress> restore(CompanionProgress progress);

  Future<void> close();
}

abstract interface class CompanionBackupRepository {
  Future<bool> save(CompanionProgress progress);

  Future<CompanionProgress?> pick();
}
