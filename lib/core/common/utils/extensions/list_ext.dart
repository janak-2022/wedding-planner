import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

extension ListExtensions<T> on List<T> {
  List<T> updateWhere(bool Function(T item) predicate, T newItem) {
    final index = indexWhere(predicate);
    if (index != -1) {
      this[index] = newItem;
    }
    return this;
  }

  List<T> updateAt(int index, T newItem) {
    if (index != -1) {
      this[index] = newItem;
    }
    return this;
  }
}

extension PagingControllerUpsert<T> on PagingController<int, T> {
  void insertIfAbsent(T item, bool Function(T) matcher) {
    final oldPages = value.pages ?? const [];

    final flat = oldPages.expand((page) => page).toList();
    if (flat.any(matcher)) return;

    flat.insert(0, item);

    final pageSize = oldPages.isNotEmpty ? oldPages.first.length : flat.length;

    final newPages = <List<T>>[];
    for (var i = 0; i < flat.length; i += pageSize) {
      final end = i + pageSize;
      newPages.add(flat.sublist(i, end.clamp(0, flat.length)));
    }

    final newKeys = List<int>.generate(newPages.length, (i) => i);

    value = value.copyWith(pages: newPages, keys: newKeys);
  }

  void deleteIfPresent(bool Function(T) matcher) {
    final oldPages = value.pages ?? const [];

    final flat = oldPages.expand((page) => page).toList();
    final filtered = flat.where((e) => !matcher(e)).toList();
    if (filtered.length == flat.length) return;

    final pageSize = oldPages.isNotEmpty ? oldPages.first.length : filtered.length;

    final newPages = <List<T>>[];
    for (var i = 0; i < filtered.length; i += pageSize) {
      final end = i + pageSize;
      newPages.add(filtered.sublist(i, end.clamp(0, filtered.length)));
    }

    final newKeys = List<int>.generate(newPages.length, (i) => i);

    value = value.copyWith(pages: newPages, keys: newKeys);
  }
}
