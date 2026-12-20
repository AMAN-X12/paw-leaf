import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pawleaf/data/breeds_api.dart';
import 'package:pawleaf/data/breeds_cache.dart';
import 'package:pawleaf/data/breeds_repository.dart';
import 'package:pawleaf/domain/breed.dart';

// Slides 11-20: fake data source, mocktail, when / thenAnswer / thenThrow / verify.

// mocktail: records calls, answers stubs (slide 14)
class MockBreedsApi extends Mock implements BreedsApi {}

// A FAKE: a simple working copy. A list instead of a database (slide 12).
class FakeBreedsCache implements BreedsCache {
  List<String> saved = [];
  int saveCalls = 0;

  @override
  Stream<List<String>> watch() => Stream.value(saved);

  @override
  Future<void> save(List<String> names) async {
    saveCalls++;
    saved = names;
  }
}

void main() {
  late MockBreedsApi api;
  late FakeBreedsCache cache;
  late BreedsRepositoryImpl repo;

  setUp(() {
    api = MockBreedsApi();
    cache = FakeBreedsCache();
    repo = BreedsRepositoryImpl(api, cache); // the data sources arrive HERE
  });

  test('refresh saves the breeds and returns true', () async {
    // Arrange: teach the mock
    when(() => api.fetchBreeds()).thenAnswer(
      (_) async => [
        const Breed(breed: 'akita'),
        const Breed(breed: 'bulldog', subBreed: 'boston'),
      ],
    );

    // Act
    final ok = await repo.refresh();

    // Assert
    expect(ok, isTrue);
    expect(cache.saved, ['akita', 'boston bulldog']);
    verify(() => api.fetchBreeds()).called(1);
  });

  test('a slow server gives false and the saved list is not touched', () async {
    when(() => api.fetchBreeds()).thenThrow(TimeoutException('too slow'));

    final ok = await repo.refresh();

    expect(ok, isFalse);
    expect(cache.saveCalls, 0);
    expect(cache.saved, isEmpty);
  });

  test('no internet keeps the breeds that were saved before', () async {
    when(() => api.fetchBreeds())
        .thenAnswer((_) async => [const Breed(breed: 'akita')]);
    await repo.refresh();

    when(() => api.fetchBreeds()).thenThrow(Exception('No connection'));
    final ok = await repo.refresh();

    expect(ok, isFalse);
    expect(await repo.watchBreeds().first, ['akita']);
  });
}
