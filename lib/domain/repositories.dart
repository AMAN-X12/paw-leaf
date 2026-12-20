import 'entities.dart';

// The contracts. Screens and use cases only know these, never Drift,
// Firestore or HTTP. The real classes are in lib/data.

abstract class CareItemsRepository {
  Stream<List<CareItem>> watchAll();
  Future<void> add(CareItem item);
  Future<void> update(CareItem item);
  Future<void> remove(String id);
}

abstract class RemindersRepository {
  Stream<List<Reminder>> watchAll();
  Future<void> add(Reminder reminder);
  Future<void> update(Reminder reminder);
  Future<void> remove(String id);
}

abstract class PhotosRepository {
  Stream<List<PhotoEntry>> watch(String itemId);
  Future<void> add(PhotoEntry photo);
}

abstract class CareLogRepository {
  Stream<List<CareEntry>> watch(String itemId);
  Future<void> add(String itemId, String title, String category,
      {bool isNote = false});
}

abstract class BreedsRepository {
  Stream<List<String>> watchBreeds();

  /// true = updated from the web, false = offline (saved data stays)
  Future<bool> refresh();
}
