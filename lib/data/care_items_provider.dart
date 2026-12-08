import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'care_items_repository.dart';
import 'sample_data.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final careItemsRepositoryProvider = Provider<CareItemsRepository>((ref) =>
    DriftCareItemsRepository(ref.watch(databaseProvider)));

final careItemsProvider = StreamProvider<List<CareItem>>((ref) =>
    ref.watch(careItemsRepositoryProvider).watchAll());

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

class DoneTasksNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {
    for (final task in sampleTasks) if (task.isDone) task.title,
  };
  void toggle(String title) {
    final next = {...state};
    next.contains(title) ? next.remove(title) : next.add(title);
    state = next;
  }
}
final doneTasksProvider =
    NotifierProvider<DoneTasksNotifier, Set<String>>(DoneTasksNotifier.new);
