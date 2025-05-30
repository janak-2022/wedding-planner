import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum Status {
  @JsonValue('to invite')
  toInvite,
  @JsonValue('invited')
  invited,
  @JsonValue('declined')
  declined,
  @JsonValue('accepted')
  accepted;

  T whenOr<T>({
    T Function()? toInvite,
    T Function()? invited,
    T Function()? declined,
    T Function()? accepted,
    required T Function() orElse,
  }) {
    switch (this) {
      case Status.toInvite:
        return toInvite?.call() ?? orElse();
      case Status.invited:
        return invited?.call() ?? orElse();
      case Status.declined:
        return declined?.call() ?? orElse();
      case Status.accepted:
        return accepted?.call() ?? orElse();
    }
  }
}
