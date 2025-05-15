extension ObjectExt on Object? {
  T? cast<T>() {
    if (this != null && this is T) {
      return this as T;
    }
    return null;
  }
}
