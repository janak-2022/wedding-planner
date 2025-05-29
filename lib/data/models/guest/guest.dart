import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest.freezed.dart';

part 'guest.g.dart';

@freezed
abstract class Guest with _$Guest {
  const Guest._();

  const factory Guest({
    @Default(Companion()) Companion mainGuest,
    @Default([]) List<Companion> companions,
    @Default('') String relationship,
    @Default('') String address,
    @Default('') String notes,
    @Default('') String accommodation,
    @Default(Gift()) Gift gift,
    @Default(0) int attachments,
    @Default([]) List<DynamicField> dynamicField,
  }) = _Guest;

  factory Guest.fromJson(Map<String, dynamic> json) => _$GuestFromJson(json);
}

@freezed
abstract class Companion with _$Companion {
  const Companion._();

  const factory Companion({
    @Default('') String firstName,
    @Default('') String lastName,
    @Default(0) int age,
    @Default('') String table,
    @Default('') String menu,
    @Default('') String tag,
    @Default('') String event,
    @JsonKey(unknownEnumValue: Status.none) @Default(Status.none) Status status,
    @JsonKey(unknownEnumValue: Gender.none) @Default(Gender.none) Gender gender,
    @JsonKey(unknownEnumValue: AgeGroup.none)
    @Default(AgeGroup.none)
    AgeGroup ageGroup,
  }) = _Companion;

  factory Companion.fromJson(Map<String, dynamic> json) =>
      _$CompanionFromJson(json);
}

@freezed
abstract class Gift with _$Gift {
  const Gift._();

  const factory Gift({
    @Default('') String description,
    @Default('') String value,
  }) = _Gift;

  factory Gift.fromJson(Map<String, dynamic> json) => _$GiftFromJson(json);
}

@freezed
abstract class DynamicField with _$DynamicField {
  const DynamicField._();

  const factory DynamicField({
    @JsonKey(name: '_id', includeFromJson: false, includeToJson: false)
    @Default('')
    String id,
    @Default('') String key,
    @Default('') String value,
  }) = _DynamicField;

  factory DynamicField.fromJson(Map<String, dynamic> json) =>
      _$DynamicFieldFromJson(json);
}
