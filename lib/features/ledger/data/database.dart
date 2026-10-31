import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class CategoryRows extends Table {
  TextColumn get id => text()();

  TextColumn get payload => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class EntryRows extends Table {
  TextColumn get id => text()();

  TextColumn get payload => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class BudgetRows extends Table {
  TextColumn get id => text()();

  TextColumn get payload => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class SettingRows extends Table {
  TextColumn get id => text()();

  TextColumn get payload => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [CategoryRows, EntryRows, BudgetRows, SettingRows])
class CashifyDatabase extends _$CashifyDatabase {
  CashifyDatabase({String name = 'cashify'})
    : super(
        driftDatabase(
          name: name,
          native: const DriftNativeOptions(
            databaseDirectory: getApplicationSupportDirectory,
          ),
        ),
      );

  CashifyDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}
