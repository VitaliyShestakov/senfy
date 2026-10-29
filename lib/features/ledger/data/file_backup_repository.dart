import '../domain/backup_repository.dart';
import '../domain/ledger.dart';
import 'backup_codec.dart';
import 'backup_files.dart';

class FileBackupRepository implements BackupRepository {
  const FileBackupRepository(this.files);

  final BackupFiles files;

  @override
  Future<bool> save(Ledger ledger) => files.save(BackupCodec.encode(ledger));

  @override
  Future<Ledger?> pick() async {
    final source = await files.open();
    return source == null ? null : BackupCodec.decode(source);
  }
}
