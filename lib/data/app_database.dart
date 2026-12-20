import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('CareItemRow')
class CareItemRows extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get type => text()();
  TextColumn get speciesName => text()();
  TextColumn get speciesId => text()();
  TextColumn get since => text()();
  @override
  Set<Column> get primaryKey => {id};
}

// Offline cache for the dog breeds that come from the REST API.
@DataClassName('BreedRow')
class BreedRows extends Table {
  TextColumn get name => text()();
  @override
  Set<Column> get primaryKey => {name};
}

@DataClassName('ReminderRow')
class ReminderRows extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get itemId => text()();
  TextColumn get forName => text()();
  TextColumn get type => text()();
  TextColumn get repeat => text()();
  DateTimeColumn get dueAt => dateTime()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PhotoRow')
class PhotoRows extends Table {
  TextColumn get id => text()();
  TextColumn get itemId => text()();
  TextColumn get label => text()();
  TextColumn get month => text()();
  DateTimeColumn get takenAt => dateTime()();
  BlobColumn get data => blob()(); // the picture bytes
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [CareItemRows, BreedRows, ReminderRows, PhotoRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // Used by tests: pass NativeDatabase.memory()
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) await m.createTable(breedRows);
          if (from < 3) {
            await m.createTable(reminderRows);
            await m.createTable(photoRows);
          }
        },
      );
}

QueryExecutor _openConnection() => driftDatabase(name: 'pawleaf_data');
