import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest.freezed.dart';

part 'guest.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

int? _zeroToNull(int? value) {
  return value != null && value > 0 ? value : null;
}

String? _toString(DropDown? value) => value?.id;

List<String>? _toStringList(List<DropDown>? values) {
  if (values != null && values.isNotEmpty) {
    return values.map((e) => e.id).toList();
  }
  return null;
}

@freezed
abstract class Guest with _$Guest {
  const Guest._();

  const factory Guest({
    required Companion mainGuest,
    List<Companion>? companions,
    @JsonKey(toJson: _emptyToNull) String? relationship,
    @JsonKey(toJson: _emptyToNull) String? address,
    @JsonKey(toJson: _emptyToNull) String? notes,
    @JsonKey(toJson: _emptyToNull) String? accommodation,
    Gift? gift,
    int? attachments,
    List<DynamicField>? dynamicField,
  }) = _Guest;

  factory Guest.fromJson(Map<String, dynamic> json) => _$GuestFromJson(json);
}

@freezed
abstract class Companion with _$Companion {
  const Companion._();

  const factory Companion({
    required String firstName,
    required String lastName,
    Status? status,
    Gender? gender,
    AgeGroup? ageGroup,
    @JsonKey(toJson: _zeroToNull) int? age,
    @JsonKey(toJson: _toString) DropDown? table,
    @JsonKey(toJson: _toString) DropDown? menu,
    @JsonKey(toJson: _toString) DropDown? event,
    @JsonKey(toJson: _toStringList) List<DropDown>? tag,
  }) = _Companion;

  factory Companion.fromJson(Map<String, dynamic> json) =>
      _$CompanionFromJson(json);
}

@freezed
abstract class Gift with _$Gift {
  const Gift._();

  const factory Gift({
    @JsonKey(toJson: _emptyToNull) String? description,
    @JsonKey(toJson: _emptyToNull) String? value,
  }) = _Gift;

  factory Gift.fromJson(Map<String, dynamic> json) => _$GiftFromJson(json);
}

@freezed
abstract class DynamicField with _$DynamicField {
  const DynamicField._();

  const factory DynamicField({
    @JsonKey(name: '_id', includeFromJson: false, includeToJson: false)
    String? id,
    @JsonKey(toJson: _emptyToNull) String? key,
    @JsonKey(toJson: _emptyToNull) String? value,
  }) = _DynamicField;

  factory DynamicField.fromJson(Map<String, dynamic> json) =>
      _$DynamicFieldFromJson(json);
}
