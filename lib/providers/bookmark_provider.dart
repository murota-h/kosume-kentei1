import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BookmarkNotifier extends StateNotifier<Set<String>> {
  BookmarkNotifier() : super({}) {
    _load();
  }

  static const _boxName = 'bookmarks';

  void _load() {
    final box = Hive.box(_boxName);
    final list = box.get('terms', defaultValue: <dynamic>[]) as List;
    state = Set<String>.from(list.map((e) => e.toString()));
  }

  Future<void> toggle(String term) async {
    final box = Hive.box(_boxName);
    final newSet = Set<String>.from(state);
    if (newSet.contains(term)) {
      newSet.remove(term);
    } else {
      newSet.add(term);
    }
    state = newSet;
    await box.put('terms', newSet.toList());
  }

  bool isBookmarked(String term) => state.contains(term);
}

final bookmarkProvider =
    StateNotifierProvider<BookmarkNotifier, Set<String>>(
        (_) => BookmarkNotifier());
