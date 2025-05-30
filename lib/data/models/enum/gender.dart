enum Gender { male, female, trans }

extension GenderX on Gender {
  T when<T>({
    required T Function() male,
    required T Function() female,
    required T Function() trans,
  }) {
    switch (this) {
      case Gender.male:
        return male();
      case Gender.female:
        return female();
      case Gender.trans:
        return trans();
    }
  }

  T maybeWhen<T>({
    T Function()? male,
    T Function()? female,
    T Function()? trans,
    required T Function() orElse,
  }) {
    switch (this) {
      case Gender.male:
        return male?.call() ?? orElse();
      case Gender.female:
        return female?.call() ?? orElse();
      case Gender.trans:
        return trans?.call() ?? orElse();
    }
  }
}
