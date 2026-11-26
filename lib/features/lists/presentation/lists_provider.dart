import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';

import '../data/list_model.dart';
import '../data/lists_repository.dart';

final listsRepositoryProvider = Provider<ListsRepository>((ref) {
  return ListsRepository();
});

final callingListsProvider = FutureProvider<List<CallingListModel>>((ref) async {
  final repo = ref.watch(listsRepositoryProvider);
  final result = await repo.getLists();
  return result.isSuccess ? (result.dataOrNull ?? []) : [];
});

class SelectedListNotifier extends StateNotifier<CallingListModel?> {
  SelectedListNotifier() : super(null) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await PrefsService.getInstance();
    final id = prefs.getSelectedListId();
    final name = prefs.getSelectedListName();
    if (id != null && name != null) {
      state = CallingListModel(id: id, name: name);
    }
  }

  Future<void> selectList(CallingListModel list) async {
    state = list;
    final prefs = await PrefsService.getInstance();
    await prefs.setSelectedList(list.id, list.name);
  }

  Future<void> clearSelection() async {
    state = null;
    final prefs = await PrefsService.getInstance();
    await prefs.clearSelectedList();
  }
}

final selectedListProvider = StateNotifierProvider<SelectedListNotifier, CallingListModel?>((ref) {
  return SelectedListNotifier();
});
