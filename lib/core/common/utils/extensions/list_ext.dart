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
