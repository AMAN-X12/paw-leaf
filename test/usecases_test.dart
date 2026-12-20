import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pawleaf/domain/entities.dart';
import 'package:pawleaf/domain/repositories.dart';
import 'package:pawleaf/domain/usecases/usecases.dart';

// Slides 21-24 idea (test one layer by faking the one below it),
// used for the use cases: the repository below is a mock or a fake.

class MockRemindersRepository extends Mock implements RemindersRepository {}

class MockBreedsRepository extends Mock implements BreedsRepository {}

class MockCareLogRepository extends Mock implements CareLogRepository {}

// FAKES: simple working copies that keep a list.
class FakeRemindersRepository implements RemindersRepository {
  final items = <Reminder>[];

  @override
  Stream<List<Reminder>> watchAll() => Stream.value(items);

  @override
  Future<void> add(Reminder r) async => items.add(r);

  @override
  Future<void> update(Reminder r) async {
    final i = items.indexWhere((x) => x.id == r.id);
    items[i] = r;
  }

  @override
  Future<void> remove(String id) async => items.removeWhere((x) => x.id == id);
}

class FakePhotosRepository implements PhotosRepository {
  final saved = <PhotoEntry>[];

  @override
  Stream<List<PhotoEntry>> watch(String itemId) => Stream.value(saved);

  @override
  Future<void> add(PhotoEntry photo) async => saved.add(photo);
}

Reminder reminder(String title) => Reminder(
      id: '1',
      title: title,
      itemId: '1',
      forName: 'Monty',
      type: 'Water',
      repeat: 'Daily',
      dueAt: DateTime(2030, 1, 1, 8),
    );

void main() {
  group('AddReminder', () {
    late MockRemindersRepository repo;
    setUp(() => repo = MockRemindersRepository());

    test('a valid reminder is saved once', () async {
      final r = reminder('Water Fern');
      when(() => repo.add(r)).thenAnswer((_) async {});

      await AddReminder(repo)(r);

      verify(() => repo.add(r)).called(1);
    });

    test('an empty title throws and nothing is saved', () {
      final bad = reminder('   ');

      expect(() => AddReminder(repo)(bad), throwsA(isA<ArgumentError>()));
      verifyNever(() => repo.add(bad));
    });
  });

  group('SetReminderDone', () {
    test('marks the saved reminder as done', () async {
      final repo = FakeRemindersRepository();
      repo.items.add(reminder('Water Fern'));

      await SetReminderDone(repo)(repo.items.first, true);

      expect(repo.items.single.done, isTrue);
    });

    test('can mark it as not done again', () async {
      final repo = FakeRemindersRepository();
      repo.items.add(reminder('Water Fern').copyWith(done: true));

      await SetReminderDone(repo)(repo.items.first, false);

      expect(repo.items.single.done, isFalse);
    });
  });

  group('RefreshBreeds', () {
    late MockBreedsRepository repo;
    setUp(() => repo = MockBreedsRepository());

    test('returns true when the list was updated', () async {
      when(() => repo.refresh()).thenAnswer((_) async => true);
      expect(await RefreshBreeds(repo)(), isTrue);
      verify(() => repo.refresh()).called(1);
    });

    test('returns false when there is no internet', () async {
      when(() => repo.refresh()).thenAnswer((_) async => false);
      expect(await RefreshBreeds(repo)(), isFalse);
    });
  });

  group('AddCareLogEntry', () {
    late MockCareLogRepository repo;
    setUp(() => repo = MockCareLogRepository());

    test('the text is trimmed before it is saved', () async {
      when(() => repo.add('1', 'Water refill', 'Water', isNote: false))
          .thenAnswer((_) async {});

      await AddCareLogEntry(repo)('1', '  Water refill ', 'Water');

      verify(() => repo.add('1', 'Water refill', 'Water', isNote: false))
          .called(1);
    });

    test('an empty text throws and nothing is saved', () {
      expect(() => AddCareLogEntry(repo)('1', '', 'Water'),
          throwsA(isA<ArgumentError>()));
      verifyNever(() => repo.add('1', '', 'Water', isNote: false));
    });

    test('a text longer than 80 characters throws (same as the rules)', () {
      final long = 'x' * 81;
      expect(() => AddCareLogEntry(repo)('1', long, 'Water'),
          throwsA(isA<ArgumentError>()));
      verifyNever(() => repo.add('1', long, 'Water', isNote: false));
    });
  });

  group('SavePhoto', () {
    test('builds the label and the month from the date', () async {
      final repo = FakePhotosRepository();

      await SavePhoto(repo)('1', Uint8List.fromList([1, 2, 3]),
          now: DateTime(2026, 11, 12));

      final photo = repo.saved.single;
      expect(photo.label, '12 Nov');
      expect(photo.month, 'November 2026');
      expect(photo.itemId, '1');
      expect(photo.bytes.length, 3);
    });
  });
}
