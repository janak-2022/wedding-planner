import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'status.g.dart';

@JsonEnum(alwaysCreate: true)
enum Status {
  @JsonValue('to invite')
  toInvite,
  @JsonValue('invited')
  invited,
  @JsonValue('declined')
  declined,
  @JsonValue('attending')
  attending;

  static Status? fromString(String value) {
    return Status.values.firstWhere((e) {
      return _$StatusEnumMap[e] == value;
    });
  }

  String toJson() => _$StatusEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case Status.toInvite:
        return context.strings.toInvite;
      case Status.invited:
        return context.strings.invited;
      case Status.declined:
        return context.strings.declined;
      case Status.attending:
        return context.strings.attending;
    }
  }

  T when<T>({
    required T Function() toInvite,
    required T Function() invited,
    required T Function() declined,
    required T Function() attending,
  }) {
    switch (this) {
      case Status.toInvite:
        return toInvite();
      case Status.invited:
        return invited();
      case Status.declined:
        return declined();
      case Status.attending:
        return attending();
    }
  }

  T whenOr<T>({
    T Function()? toInvite,
    T Function()? invited,
    T Function()? declined,
    T Function()? attending,
    required T Function() orElse,
  }) {
    switch (this) {
      case Status.toInvite:
        return toInvite?.call() ?? orElse();
      case Status.invited:
        return invited?.call() ?? orElse();
      case Status.declined:
        return declined?.call() ?? orElse();
      case Status.attending:
        return attending?.call() ?? orElse();
    }
  }
}
