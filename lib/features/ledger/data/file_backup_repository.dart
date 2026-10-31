import 'package:cashify/features/ledger/data/backup_codec.dart';
import 'package:cashify/features/ledger/data/backup_files.dart';
import 'package:cashify/features/ledger/domain/backup_repository.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';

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
