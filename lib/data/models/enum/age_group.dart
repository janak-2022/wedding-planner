enum AgeGroup { adult, child, baby, none }

extension AgeGroupX on AgeGroup {
  T when<T>({
    required T Function() adult,
    required T Function() child,
    required T Function() baby,
    required T Function() none,
  }) {
    switch (this) {
      case AgeGroup.adult:
        return adult();
      case AgeGroup.child:
        return child();
      case AgeGroup.baby:
        return baby();
      case AgeGroup.none:
        return none();
    }
  }

  T maybeWhen<T>({
    T Function()? adult,
    T Function()? child,
    T Function()? baby,
    T Function()? none,
    required T Function() orElse,
  }) {
    switch (this) {
      case AgeGroup.adult:
        return adult?.call() ?? orElse();
      case AgeGroup.child:
        return child?.call() ?? orElse();
      case AgeGroup.baby:
        return baby?.call() ?? orElse();
      case AgeGroup.none:
        return none?.call() ?? orElse();
    }
  }
}
