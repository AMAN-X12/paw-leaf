import 'package:drift/drift.dart';

import '../domain/entities.dart';
import '../domain/repositories.dart';
import 'app_database.dart';

// Photos are stored inside the Drift database (as bytes), so they survive a
// restart and work on the phone and in the browser.
class DriftPhotosRepository implements PhotosRepository {
  DriftPhotosRepository(this._db);
  final AppDatabase _db;

  @override
  Stream<List<PhotoEntry>> watch(String itemId) =>
      (_db.select(_db.photoRows)
            ..where((t) => t.itemId.equals(itemId))
            ..orderBy([(t) => OrderingTerm.desc(t.takenAt)]))
          .watch()
          .map((rows) => rows
              .map((r) => PhotoEntry(
                    id: r.id,
                    itemId: r.itemId,
                    label: r.label,
                    month: r.month,
                    takenAt: r.takenAt,
                    bytes: r.data,
                  ))
              .toList());

  @override
  Future<void> add(PhotoEntry p) => _db.into(_db.photoRows).insert(
        PhotoRowsCompanion.insert(
          id: p.id,
          itemId: p.itemId,
          label: p.label,
          month: p.month,
          takenAt: p.takenAt,
          data: p.bytes,
        ),
      );
}
