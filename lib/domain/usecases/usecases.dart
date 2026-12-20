import 'dart:typed_data';

import '../entities.dart';
import '../repositories.dart';

// Use cases = one thing the user can do, with its business rules.

class RefreshBreeds {
  RefreshBreeds(this._repo);
  final BreedsRepository _repo;
  Future<bool> call() => _repo.refresh();
}

class AddReminder {
  AddReminder(this._repo);
  final RemindersRepository _repo;

  Future<void> call(Reminder reminder) {
    if (reminder.title.trim().isEmpty) {
      throw ArgumentError('Please enter a title');
    }
    return _repo.add(reminder);
  }
}

class SetReminderDone {
  SetReminderDone(this._repo);
  final RemindersRepository _repo;
  Future<void> call(Reminder reminder, bool done) =>
      _repo.update(reminder.copyWith(done: done));
}

class AddCareLogEntry {
  AddCareLogEntry(this._repo);
  final CareLogRepository _repo;

  // Same limit as the Firestore rules (1 to 80 characters).
  Future<void> call(String itemId, String title, String category,
      {bool isNote = false}) {
    final clean = title.trim();
    if (clean.isEmpty || clean.length > 80) {
      throw ArgumentError('Text must be 1 to 80 characters');
    }
    return _repo.add(itemId, clean, category, isNote: isNote);
  }
}

class SavePhoto {
  SavePhoto(this._repo);
  final PhotosRepository _repo;

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June', 'July',
    'August', 'September', 'October', 'November', 'December'
  ];

  Future<void> call(String itemId, Uint8List bytes, {DateTime? now}) {
    final t = now ?? DateTime.now();
    final monthName = _months[t.month - 1];
    return _repo.add(PhotoEntry(
      id: 'p${t.microsecondsSinceEpoch}',
      itemId: itemId,
      label: '${t.day} ${monthName.substring(0, 3)}',
      month: '$monthName ${t.year}',
      takenAt: t,
      bytes: bytes,
    ));
  }
}
