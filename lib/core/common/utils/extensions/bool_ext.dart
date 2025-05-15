extension BoolExtensions on bool {
  T when<T>(T Function() onTrue, T Function() onFalse) {
    return this ? onTrue() : onFalse();
  }
}
