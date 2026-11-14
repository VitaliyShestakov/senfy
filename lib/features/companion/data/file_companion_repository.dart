import 'dart:async';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:senfy/core/app_environment.dart';
import 'package:senfy/features/companion/data/companion_codec.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/ledger/data/backup_files.dart';

class FileCompanionRepository implements CompanionRepository {
  FileCompanionRepository({required this.environment});

  final AppEnvironment environment;
  final _changes = StreamController<CompanionProgress>.broadcast();
  Future<void> _pending = Future<void>.value();

  Future<File> _file() async {
    final directory = await getApplicationSupportDirectory();
    return File('${directory.path}/senfy_companion_${environment.code}.json');
  }

  Future<CompanionProgress> _read() async {
    final file = await _file();
    if (!await file.exists()) {
      return CompanionProgress();
    }
    return CompanionCodec.decode(await file.readAsString());
  }

  @override
  Future<CompanionProgress> read() async {
    await _pending;
    return _read();
  }

  @override
  Stream<CompanionProgress> watch() => _changes.stream;

  @override
  Future<CompanionProgress> update(
    CompanionProgress Function(CompanionProgress current) change,
  ) => _write(() async => change(await _read()));

  @override
  Future<CompanionProgress> restore(CompanionProgress progress) =>
      _write(() async => progress);

  Future<CompanionProgress> _write(
    Future<CompanionProgress> Function() change,
  ) {
    final result = Completer<CompanionProgress>();
    _pending = _pending.then((_) async {
      try {
        final progress = await change();
        final source = CompanionCodec.encode(progress);
        CompanionCodec.decode(source);
        final file = await _file();
        final temporary = File('${file.path}.tmp');
        await temporary.writeAsString(source, flush: true);
        await temporary.rename(file.path);
        _changes.add(progress);
        result.complete(progress);
      } catch (error, stack) {
        result.completeError(error, stack);
      }
    });
    return result.future;
  }

  @override
  Future<void> close() async {
    await _pending;
    await _changes.close();
  }
}

class FileCompanionBackupRepository implements CompanionBackupRepository {
  const FileCompanionBackupRepository();

  static const _files = BackupFiles(filenamePrefix: 'senfy-companion');

  @override
  Future<bool> save(CompanionProgress progress) =>
      _files.save(CompanionCodec.encode(progress));

  @override
  Future<CompanionProgress?> pick() async {
    final source = await _files.open();
    return source == null ? null : CompanionCodec.decode(source);
  }
}
