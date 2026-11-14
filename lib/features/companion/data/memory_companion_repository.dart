import 'dart:async';

import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';

/// Isolated storage for previews and explicitly composed in-memory applications.
class MemoryCompanionRepository implements CompanionRepository {
  CompanionProgress _progress = CompanionProgress();
  final _changes = StreamController<CompanionProgress>.broadcast();

  @override
  Future<CompanionProgress> read() async => _progress;

  @override
  Stream<CompanionProgress> watch() => _changes.stream;

  @override
  Future<CompanionProgress> update(
    CompanionProgress Function(CompanionProgress current) change,
  ) async {
    _progress = change(_progress);
    _changes.add(_progress);
    return _progress;
  }

  @override
  Future<CompanionProgress> restore(CompanionProgress progress) =>
      update((_) => progress);

  @override
  Future<void> close() => _changes.close();
}
