import 'package:drift/drift.dart';

import '../domain/entities.dart';
import '../domain/repositories.dart';
import 'app_database.dart';

class DriftRemindersRepository implements RemindersRepository {
  DriftRemindersRepository(this._db);
  final AppDatabase _db;
  Future<void>? _seedFuture;

  // First start: a few demo reminders so the screen is not empty.
  Future<void> _seedIfEmpty() => _seedFuture ??= () async {
        final existing = await _db.select(_db.reminderRows).get();
        if (existing.isNotEmpty) return;
        final now = DateTime.now();
        final seeds = [
          ('r1', 'Water Fern', '3', 'Fern', 'Water', 'Every 7 days',
              now.subtract(const Duration(days: 1))),
          ('r2', 'Feed Monty', '1', 'Monty', 'Feed', 'Daily',
              now.add(const Duration(hours: 2))),
          ('r3', 'Water Monstera', '2', 'Monstera', 'Water', 'Every 7 days',
              now.add(const Duration(days: 1))),
          ('r4', 'Vet visit for Luna', '4', 'Luna', 'Vet visit',
              'Does not repeat', now.add(const Duration(days: 5))),
        ];
        await _db.batch((batch) {
          batch.insertAll(_db.reminderRows, [
            for (final s in seeds)
              ReminderRowsCompanion.insert(
                id: s.$1,
                title: s.$2,
                itemId: s.$3,
                forName: s.$4,
                type: s.$5,
                repeat: s.$6,
                dueAt: s.$7,
              ),
          ]);
        });
      }();

  Reminder _fromRow(ReminderRow r) => Reminder(
        id: r.id,
        title: r.title,
        itemId: r.itemId,
        forName: r.forName,
        type: r.type,
        repeat: r.repeat,
        dueAt: r.dueAt,
        done: r.done,
        enabled: r.enabled,
      );

  ReminderRowsCompanion _toCompanion(Reminder r) => ReminderRowsCompanion.insert(
        id: r.id,
        title: r.title,
        itemId: r.itemId,
        forName: r.forName,
        type: r.type,
        repeat: r.repeat,
        dueAt: r.dueAt,
        done: Value(r.done),
        enabled: Value(r.enabled),
      );

  @override
  Stream<List<Reminder>> watchAll() async* {
    await _seedIfEmpty();
    yield* (_db.select(_db.reminderRows)
          ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]))
        .watch()
        .map((rows) => rows.map(_fromRow).toList());
  }

  @override
  Future<void> add(Reminder reminder) =>
      _db.into(_db.reminderRows).insert(_toCompanion(reminder));

  @override
  Future<void> update(Reminder r) =>
      (_db.update(_db.reminderRows)..where((t) => t.id.equals(r.id)))
          .write(ReminderRowsCompanion(
        title: Value(r.title),
        itemId: Value(r.itemId),
        forName: Value(r.forName),
        type: Value(r.type),
        repeat: Value(r.repeat),
        dueAt: Value(r.dueAt),
        done: Value(r.done),
        enabled: Value(r.enabled),
      ));

  @override
  Future<void> remove(String id) =>
      (_db.delete(_db.reminderRows)..where((t) => t.id.equals(id))).go();
}
