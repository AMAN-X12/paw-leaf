import 'package:drift/drift.dart';

import 'app_database.dart';
import 'breeds_cache.dart';

// The real cache: a Drift table.
class DriftBreedsCache implements BreedsCache {
  DriftBreedsCache(this._db);
  final AppDatabase _db;

  @override
  Stream<List<String>> watch() => (_db.select(_db.breedRows)
        ..orderBy([(t) => OrderingTerm.asc(t.name)]))
      .watch()
      .map((rows) => rows.map((r) => r.name).toList());

  @override
  Future<void> save(List<String> names) => _db.batch((batch) {
        batch.insertAll(
          _db.breedRows,
          [for (final n in names) BreedRowsCompanion.insert(name: n)],
          mode: InsertMode.insertOrReplace,
        );
      });
}
