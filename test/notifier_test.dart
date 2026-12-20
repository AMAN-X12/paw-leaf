import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pawleaf/domain/entities.dart';
import 'package:pawleaf/domain/repositories.dart';
import 'package:pawleaf/presentation/providers/providers.dart';

// Slides 21-24: a ProviderContainer, overrides, and the sequence of states.

class MockRemindersRepository extends Mock implements RemindersRepository {}

void main() {
  late ProviderContainer container;

  group('favourites notifier', () {
    setUp(() {
      container = ProviderContainer();
      addTearDown(container.dispose);
    });

    test('starts with nothing', () {
      expect(container.read(favoriteItemsProvider), isEmpty);
    });

    test('toggle adds, then removes (two states)', () {
      final states = <Set<String>>[];
      container.listen(favoriteItemsProvider, (_, next) => states.add(next));

      container.read(favoriteItemsProvider.notifier).toggle('1');
      container.read(favoriteItemsProvider.notifier).toggle('1');

      expect(states.length, 2);
      expect(states.first, {'1'});
      expect(states.last, isEmpty);
    });
  });

  group('reminders provider with a fake repository', () {
    late MockRemindersRepository repo;

    final reminders = [
      Reminder(
        id: '1',
        title: 'Water Fern',
        itemId: '3',
        forName: 'Fern',
        type: 'Water',
        repeat: 'Daily',
        dueAt: DateTime(2030, 1, 1),
      ),
    ];

    setUp(() {
      repo = MockRemindersRepository();
      container = ProviderContainer(overrides: [
        remindersRepositoryProvider.overrideWithValue(repo),
      ]);
      addTearDown(container.dispose);
    });

    test('loading, then data', () async {
      when(() => repo.watchAll()).thenAnswer((_) => Stream.value(reminders));

      // keep a listener open, like a screen would
      final sub = container.listen(remindersProvider, (_, __) {});

      // first state: loading
      expect(sub.read().isLoading, isTrue);

      await container.read(remindersProvider.future);

      // last state: the reminders
      expect(sub.read().value, reminders);
      verify(() => repo.watchAll()).called(1);
    });
  });
}