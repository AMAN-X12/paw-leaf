import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sample_data.dart';

class CareItemsNotifier extends Notifier<List<CareItem>> {
  @override
  List<CareItem> build() => sampleItems;

  void add(CareItem item) {
    state = [...state, item];
  }

  void remove(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  void update(CareItem updatedItem) {
    state = [
      for (final item in state)
        if (item.id == updatedItem.id) updatedItem else item,
    ];
  }
}

final careItemsProvider =
    NotifierProvider<CareItemsNotifier, List<CareItem>>(
  CareItemsNotifier.new,
);

class FavoriteItemsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String id) {
    final updated = {...state};
    if (updated.contains(id)) {
      updated.remove(id);
    } else {
      updated.add(id);
    }
    state = updated;
  }
}

final favoriteItemsProvider =
    NotifierProvider<FavoriteItemsNotifier, Set<String>>(
  FavoriteItemsNotifier.new,
);

class DoneTasksNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {
        for (final task in sampleTasks)
          if (task.isDone) task.title,
      };

  void toggle(String title) {
    final updated = {...state};
    if (updated.contains(title)) {
      updated.remove(title);
    } else {
      updated.add(title);
    }
    state = updated;
  }
}

final doneTasksProvider =
    NotifierProvider<DoneTasksNotifier, Set<String>>(
  DoneTasksNotifier.new,
);
