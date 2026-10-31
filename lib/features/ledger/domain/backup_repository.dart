import 'package:cashify/features/ledger/domain/ledger.dart';

abstract interface class BackupRepository {
  Future<bool> save(Ledger ledger);

  Future<Ledger?> pick();
}
