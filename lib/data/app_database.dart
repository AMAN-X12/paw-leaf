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

@DriftDatabase(tables: [CareItemRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  @override
  int get schemaVersion => 1;
}

QueryExecutor _openConnection() => driftDatabase(name: 'pawleaf_data');
