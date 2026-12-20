import 'package:flutter_test/flutter_test.dart';
import 'package:pawleaf/domain/breed.dart';
import 'package:pawleaf/domain/entities.dart';

// Slides 7-9: test, expect, group, setUp, Arrange / Act / Assert.

// typed by hand: plays the part of the JSON a server would send
const json = {'breed': 'bulldog', 'subBreed': 'boston'};

void main() {
  group('Breed', () {
    late Breed breed;
    setUp(() => breed = Breed.fromJson(json)); // runs before EACH test

    test('fromJson reads the fields', () {
      expect(breed.breed, 'bulldog');
      expect(breed.subBreed, 'boston');
    });

    test('name puts the sub-breed first', () {
      expect(breed.name, 'boston bulldog');
    });

    test('a breed without a sub-breed', () {
      final akita = Breed.fromJson({'breed': 'akita'});
      expect(akita.subBreed, isNull);
      expect(akita.name, 'akita');
    });
  });

  group('Reminder', () {
    final now = DateTime(2026, 12, 20, 12);

    Reminder at(DateTime due) => Reminder(
          id: '1',
          title: 'Water Fern',
          itemId: '3',
          forName: 'Fern',
          type: 'Water',
          repeat: 'Daily',
          dueAt: due,
        );

    test('a time in the past is overdue', () {
      expect(at(DateTime(2026, 12, 20, 9)).groupAt(now), ReminderGroup.overdue);
    });

    test('later today is today', () {
      expect(at(DateTime(2026, 12, 20, 18)).groupAt(now), ReminderGroup.today);
    });

    test('next day is tomorrow', () {
      expect(
          at(DateTime(2026, 12, 21, 9)).groupAt(now), ReminderGroup.tomorrow);
    });

    test('a week away is later', () {
      expect(at(DateTime(2026, 12, 27, 9)).groupAt(now), ReminderGroup.later);
    });

    test('schedule text of a repeating reminder', () {
      expect(at(DateTime(2026, 12, 25, 9, 5)).scheduleAt(now), 'Daily | 9:05');
    });

    test('an overdue reminder says it was due', () {
      final text = at(DateTime(2026, 12, 20, 9)).scheduleAt(now);
      expect(text.startsWith('Was due'), isTrue);
    });

    test('copyWith changes only done', () {
      final done = at(DateTime(2026, 12, 25)).copyWith(done: true);
      expect(done.done, isTrue);
      expect(done.title, 'Water Fern');
    });
  });

  group('itemByIdOrNull', () {
    const items = [
      CareItem(
        id: '1',
        name: 'Monty',
        description: '',
        type: IconType.pet,
        speciesName: 'Dog',
        speciesId: 'dog',
        since: '1 year',
      ),
    ];

    test('finds an item', () => expect(itemByIdOrNull(items, '1')?.name, 'Monty'));
    test('returns null when it is missing', () {
      expect(itemByIdOrNull(items, '99'), isNull);
    });
  });
}
