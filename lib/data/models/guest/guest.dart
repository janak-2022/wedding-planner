import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest.freezed.dart';

part 'guest.g.dart';

@freezed
abstract class Guest with _$Guest {
  const Guest._();

  const factory Guest({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String fullName,
    Gender? gender,
    AgeGroup? ageGroup,
    Status? status,
    DropDown? table,
    DropDown? menu,
    DropDown? relationship,
    @Default(0) int companionCount,
    @Default([]) List<Companion> companions,
    @Default([]) List<DynamicField> dynamicField,
  }) = _Guest;

  factory Guest.fromJson(Map<String, dynamic> json) => _$GuestFromJson(json);
}

@freezed
abstract class Companion with _$Companion {
  const Companion._();

  const factory Companion({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String fullName,
    Gender? gender,
    AgeGroup? ageGroup,
    Status? status,
    DropDown? table,
    DropDown? menu,
    @Default([]) List<DynamicField> dynamicField,
  }) = _Companion;

  factory Companion.fromJson(Map<String, dynamic> json) =>
      _$CompanionFromJson(json);
}

@freezed
abstract class DynamicField with _$DynamicField {
  const DynamicField._();

  const factory DynamicField({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String key,
    @Default('') String value,
  }) = _DynamicField;

  factory DynamicField.fromJson(Map<String, dynamic> json) =>
      _$DynamicFieldFromJson(json);
}
