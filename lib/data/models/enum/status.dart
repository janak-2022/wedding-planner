enum Status { toInvite, invited, declined, accepted, none }

extension StatusX on Status {
  T when<T>({
    required T Function() invited,
    required T Function() toInvite,
    required T Function() accepted,
    required T Function() declined,
    required T Function() none,
  }) {
    switch (this) {
      case Status.invited:
        return invited();
      case Status.toInvite:
        return toInvite();
      case Status.accepted:
        return accepted();
      case Status.declined:
        return declined();
      case Status.none:
        return none();
    }
  }

  T maybeWhen<T>({
    T Function()? invited,
    T Function()? toInvite,
    T Function()? accepted,
    T Function()? declined,
    T Function()? none,
    required T Function() orElse,
  }) {
    switch (this) {
      case Status.invited:
        return invited?.call() ?? orElse();
      case Status.toInvite:
        return toInvite?.call() ?? orElse();
      case Status.accepted:
        return accepted?.call() ?? orElse();
      case Status.declined:
        return declined?.call() ?? orElse();
      case Status.none:
        return none?.call() ?? orElse();
    }
  }
}
