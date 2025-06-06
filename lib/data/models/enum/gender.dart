import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'gender.g.dart';

@JsonEnum(alwaysCreate: true)
enum Gender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female,
  @JsonValue('trans')
  trans;

  String toJson() => _$GenderEnumMap[this]!;

  static Gender? fromString(String value) {
    return Gender.values.firstWhere((e) {
      return _$GenderEnumMap[e] == value;
    });
  }

  String localizedValue(BuildContext context) {
    switch (this) {
      case Gender.male:
        return context.strings.male;
      case Gender.female:
        return context.strings.female;
      case Gender.trans:
        return context.strings.trans;
    }
  }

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
}
