import 'package:drift/drift.dart';

import 'app_database.dart';
import 'sample_data.dart';

abstract class CareItemsRepository {
  Stream<List<CareItem>> watchAll();
  Future<void> add(CareItem item);
  Future<void> update(CareItem item);
  Future<void> remove(String id);
}

class DriftCareItemsRepository implements CareItemsRepository {
  DriftCareItemsRepository(this._db);
  final AppDatabase _db;
  Future<void>? _seedFuture;

  Future<void> _seedIfEmpty() => _seedFuture ??= () async {
        final existing = await _db.select(_db.careItemRows).get();
        if (existing.isNotEmpty) return;
        await _db.batch((batch) {
          batch.insertAll(
            _db.careItemRows,
            sampleItems.map((item) => CareItemRowsCompanion.insert(
              id: item.id,
              name: item.name,
              description: Value(item.description),
              type: item.type.name,
              speciesName: item.speciesName,
              speciesId: item.speciesId,
              since: item.since,
            )).toList(),
          );
        });
      }();

  CareItem _fromRow(CareItemRow row) => CareItem(
        id: row.id,
        name: row.name,
        description: row.description,
        type: IconType.values.firstWhere((v) => v.name == row.type,
            orElse: () => IconType.pet),
        speciesName: row.speciesName,
        speciesId: row.speciesId,
        since: row.since,
      );

  CareItemsRowsCompanion _toCompanion(CareItem item) => CareItemsRowsCompanion.insert(
        id: item.id,
        name: item.name,
        description: Value(item.description),
        type: item.type.name,
        speciesName: item.speciesName,
        speciesId: item.speciesId,
        since: item.since,
      );

  @override
  Stream<List<CareItem>> watchAll() async* {
    await _seedIfEmpty();
    yield* (_db.select(_db.careItemRows)
          ..orderBy([(row) => OrderingTerm.asc(row.name)]))
        .watch()
        .map((rows) => rows.map(_fromRow).toList());
  }

  @override
  Future<void> add(CareItem item) async {
    await _db.into(_db.careItemRows).insert(_toCompanion(item));
  }

  @override
  Future<void> update(CareItem item) async {
    await (_db.update(_db.careItemRows)..where((row) => row.id.equals(item.id)))
        .write(CareItemRowsCompanion(
          name: Value(item.name),
          description: Value(item.description),
          type: Value(item.type.name),
          speciesName: Value(item.speciesName),
          speciesId: Value(item.speciesId),
          since: Value(item.since),
        ));
  }

  @override
  Future<void> remove(String id) async {
    await (_db.delete(_db.careItemRows)..where((row) => row.id.equals(id))).go();
  }
}
