import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../../domain/usecases/usecases.dart';

// Riverpod gives the screens their data. main.dart overrides the repository
// providers with the real objects (from get_it); tests override them with fakes.

final careItemsRepositoryProvider =
    Provider<CareItemsRepository>(
    (ref) => throw UnimplementedError('main.dart gives the real one'));
final remindersRepositoryProvider =
    Provider<RemindersRepository>(
    (ref) => throw UnimplementedError('main.dart gives the real one'));
final photosRepositoryProvider =
    Provider<PhotosRepository>(
    (ref) => throw UnimplementedError('main.dart gives the real one'));
final careLogRepositoryProvider =
    Provider<CareLogRepository>(
    (ref) => throw UnimplementedError('main.dart gives the real one'));
final breedsRepositoryProvider =
    Provider<BreedsRepository>(
    (ref) => throw UnimplementedError('main.dart gives the real one'));

// use cases
final refreshBreedsProvider =
    Provider<RefreshBreeds>((ref) => RefreshBreeds(ref.watch(breedsRepositoryProvider)));
final addReminderProvider =
    Provider<AddReminder>((ref) => AddReminder(ref.watch(remindersRepositoryProvider)));
final setReminderDoneProvider = Provider<SetReminderDone>(
    (ref) => SetReminderDone(ref.watch(remindersRepositoryProvider)));
final addCareLogEntryProvider = Provider<AddCareLogEntry>(
    (ref) => AddCareLogEntry(ref.watch(careLogRepositoryProvider)));
final savePhotoProvider =
    Provider<SavePhoto>((ref) => SavePhoto(ref.watch(photosRepositoryProvider)));

// streams the screens watch
final careItemsProvider = StreamProvider<List<CareItem>>(
    (ref) => ref.watch(careItemsRepositoryProvider).watchAll());

final remindersProvider = StreamProvider<List<Reminder>>(
    (ref) => ref.watch(remindersRepositoryProvider).watchAll());

final photosProvider = StreamProvider.family<List<PhotoEntry>, String>(
    (ref, itemId) => ref.watch(photosRepositoryProvider).watch(itemId));

final careLogProvider = StreamProvider.family<List<CareEntry>, String>(
    (ref, itemId) => ref.watch(careLogRepositoryProvider).watch(itemId));

final breedsProvider = StreamProvider<List<String>>(
    (ref) => ref.watch(breedsRepositoryProvider).watchBreeds());

// favourites live only in memory (a simple UI preference)
class FavoriteItemsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};
  void toggle(String id) {
    final next = {...state};
    next.contains(id) ? next.remove(id) : next.add(id);
    state = next;
  }
}

final favoriteItemsProvider =
    NotifierProvider<FavoriteItemsNotifier, Set<String>>(FavoriteItemsNotifier.new);

// Finds an item by id. Never throws: a placeholder is returned if it is gone.
CareItem itemById(List<CareItem> items, String id) =>
    itemByIdOrNull(items, id) ??
    const CareItem(
      id: '',
      name: 'Unknown',
      description: '',
      type: IconType.pet,
      speciesName: '',
      speciesId: '',
      since: '',
    );

// Settings: the time a new reminder starts with.
class DefaultReminderTimeNotifier extends Notifier<TimeOfDay> {
  @override
  TimeOfDay build() => const TimeOfDay(hour: 9, minute: 0);
  void set(TimeOfDay time) => state = time;
}

final defaultReminderTimeProvider =
    NotifierProvider<DefaultReminderTimeNotifier, TimeOfDay>(
        DefaultReminderTimeNotifier.new);

// Settings: is the Care log locked with the fingerprint?
class CareLogLockNotifier extends Notifier<bool> {
  CareLogLockNotifier([this._saved = false]);
  final bool _saved;
  static const key = 'careLogLock';

  @override
  bool build() => _saved;

  Future<void> set(bool locked) async {
    state = locked;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, locked);
  }
}

final careLogLockProvider =
    NotifierProvider<CareLogLockNotifier, bool>(CareLogLockNotifier.new);
