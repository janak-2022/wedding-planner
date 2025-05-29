enum Gender { male, female, trans, none }

extension GenderX on Gender {
  T when<T>({
    required T Function() male,
    required T Function() female,
    required T Function() trans,
    required T Function() none,
  }) {
    switch (this) {
      case Gender.male:
        return male();
      case Gender.female:
        return female();
      case Gender.trans:
        return trans();
      case Gender.none:
        return none();
    }
  }

  T maybeWhen<T>({
    T Function()? male,
    T Function()? female,
    T Function()? trans,
    T Function()? none,
    required T Function() orElse,
  }) {
    switch (this) {
      case Gender.male:
        return male?.call() ?? orElse();
      case Gender.female:
        return female?.call() ?? orElse();
      case Gender.trans:
        return trans?.call() ?? orElse();
      case Gender.none:
        return none?.call() ?? orElse();
    }
  }
}
