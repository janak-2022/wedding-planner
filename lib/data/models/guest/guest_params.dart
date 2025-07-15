import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_params.freezed.dart';
part 'guest_params.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

int? _zeroToNull(int? value) {
  return value != null && value > 0 ? value : null;
}

String? _toString(DropDown? value) => value?.id;

List<String>? _toStringList(List<dynamic>? values) {
  if (values != null && values is List<DropDown> && values.isNotEmpty) {
    return values.map((e) => e.id).toList();
  } else if (values != null && values is List<Timetable> && values.isNotEmpty) {
    return values.map((e) => e.id).toList();
  }
  return null;
}

int? _toLength(List<String>? values) => values?.length;

@freezed
abstract class GuestParams with _$GuestParams {
  const GuestParams._();

  const factory GuestParams({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    required CompanionParams mainGuest,
    List<CompanionParams>? companions,
    @JsonKey(toJson: _emptyToNull) String? relationship,
    @JsonKey(toJson: _emptyToNull) String? address,
    @JsonKey(toJson: _emptyToNull) String? notes,
    @JsonKey(toJson: _emptyToNull) String? accommodation,
    GiftParams? gift,
    @JsonKey(toJson: _toLength) List<String>? attachments,
    List<DynamicFieldParams>? dynamicField,
  }) = _GuestParams;

  factory GuestParams.fromJson(Map<String, dynamic> json) =>
      _$GuestParamsFromJson(json);
}

@freezed
abstract class CompanionParams with _$CompanionParams {
  const CompanionParams._();

  const factory CompanionParams({
    @JsonKey(includeIfNull: false) String? id,
    required String firstName,
    required String lastName,
    Status? status,
    Gender? gender,
    AgeGroup? ageGroup,
    @JsonKey(toJson: _zeroToNull) int? age,
    @JsonKey(toJson: _toString) DropDown? table,
    @JsonKey(toJson: _toString) DropDown? menu,
    @JsonKey(toJson: _toStringList) List<Timetable>? event,
    @JsonKey(toJson: _toStringList) List<DropDown>? tag,
  }) = _CompanionParams;

  factory CompanionParams.fromJson(Map<String, dynamic> json) =>
      _$CompanionParamsFromJson(json);
}

@freezed
abstract class GiftParams with _$GiftParams {
  const GiftParams._();

  const factory GiftParams({
    @JsonKey(toJson: _emptyToNull) String? description,
    @JsonKey(toJson: _emptyToNull) String? value,
  }) = _GiftParams;

  factory GiftParams.fromJson(Map<String, dynamic> json) =>
      _$GiftParamsFromJson(json);
}

@freezed
abstract class DynamicFieldParams with _$DynamicFieldParams {
  const DynamicFieldParams._();

  const factory DynamicFieldParams({
    @JsonKey(includeToJson: false) String? id,
    @JsonKey(toJson: _emptyToNull) String? key,
    @JsonKey(toJson: _emptyToNull) String? value,
  }) = _DynamicFieldParams;

  factory DynamicFieldParams.fromJson(Map<String, dynamic> json) =>
      _$DynamicFieldParamsFromJson(json);
}
