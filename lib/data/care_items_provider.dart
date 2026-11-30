
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sample_data.dart';

class CareItemsNotifier extends Notifier<List<CareItem>> {
  int nextId = 5;

  @override
  List<CareItem> build() {
    return sampleItems;
  }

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
