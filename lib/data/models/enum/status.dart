import 'package:json_annotation/json_annotation.dart';

enum Status {
  @JsonValue('to invite')
  toInvite,
  @JsonValue('invited')
  invited,
  @JsonValue('declined')
  declined,
  @JsonValue('accepted')
  accepted,
}

extension StatusX on Status {
  T when<T>({
    required T Function() invited,
    required T Function() toInvite,
    required T Function() accepted,
    required T Function() declined,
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
    }
  }

  T maybeWhen<T>({
    T Function()? invited,
    T Function()? toInvite,
    T Function()? accepted,
    T Function()? declined,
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
    }
  }
}
