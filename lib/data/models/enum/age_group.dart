import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

@JsonEnum(alwaysCreate: true)
enum AgeGroup {
  @JsonValue('adult')
  adult,
  @JsonValue('child')
  child,
  @JsonValue('baby')
  baby;

  String localizedValue(BuildContext context) {
    switch (this) {
      case AgeGroup.adult:
        return context.strings.adult;
      case AgeGroup.child:
        return context.strings.child;
      case AgeGroup.baby:
        return context.strings.baby;
    }
  }

  T when<T>({
    required T Function() adult,
    required T Function() child,
    required T Function() baby,
  }) {
    switch (this) {
      case AgeGroup.adult:
        return adult();
      case AgeGroup.child:
        return child();
      case AgeGroup.baby:
        return baby();
    }
  }
}
