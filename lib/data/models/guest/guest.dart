import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest.freezed.dart';

part 'guest.g.dart';

@freezed
abstract class Guest with _$Guest {
  const Guest._();

  const factory Guest({
    @JsonKey(name: '_id') String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    Gender? gender,
    AgeGroup? ageGroup,
    Status? status,
    TableInfo? table,
    MenuInfo? menu,
    int? companionCount,
    List<Companion>? companions,
    List<DynamicField>? dynamicField,
  }) = _Guest;

  factory Guest.fromJson(Map<String, dynamic> json) => _$GuestFromJson(json);
}

@freezed
abstract class Companion with _$Companion {
  const Companion._();

  const factory Companion({
    @JsonKey(name: '_id') String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    Gender? gender,
    AgeGroup? ageGroup,
    Status? status,
    MenuInfo? menu,
    List<DynamicField>? dynamicField,
  }) = _Companion;

  factory Companion.fromJson(Map<String, dynamic> json) =>
      _$CompanionFromJson(json);
}

@freezed
abstract class DynamicField with _$DynamicField {
  const DynamicField._();

  const factory DynamicField({
    @JsonKey(name: '_id') String? id,
    String? key,
    String? value,
  }) = _DynamicField;

  factory DynamicField.fromJson(Map<String, dynamic> json) =>
      _$DynamicFieldFromJson(json);
}

@freezed
abstract class TableInfo with _$TableInfo {
  const TableInfo._();

  const factory TableInfo({@JsonKey(name: '_id') String? id, String? name}) =
      _TableInfo;

  factory TableInfo.fromJson(Map<String, dynamic> json) =>
      _$TableInfoFromJson(json);
}

@freezed
abstract class MenuInfo with _$MenuInfo {
  const MenuInfo._();

  const factory MenuInfo({@JsonKey(name: '_id') String? id, String? name}) =
      _MenuInfo;

  factory MenuInfo.fromJson(Map<String, dynamic> json) =>
      _$MenuInfoFromJson(json);
}
