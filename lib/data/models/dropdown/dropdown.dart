import 'package:freezed_annotation/freezed_annotation.dart';

part 'dropdown.freezed.dart';

part 'dropdown.g.dart';

@freezed
abstract class DropDown with _$DropDown {
  const DropDown._();

  const factory DropDown({
    @JsonKey(name: '_id') @Default('') String id,
    @Default(0) int capacity,
    @Default(0) int allocated,
    @Default('') String name,
  }) = _DropDown;

  factory DropDown.fromJson(Map<String, dynamic> json) =>
      _$DropDownFromJson(json);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DropDown && other.id == id && other.name == name);

  @override
  int get hashCode => Object.hash(id, name);
}

@freezed
abstract class DropDownParams with _$DropDownParams {
  const DropDownParams._();

  const factory DropDownParams({
    @JsonKey(includeToJson: false, includeFromJson: false) String? id,
    @Default('') String name,
    @JsonKey(includeIfNull: false) int? capacity,
  }) = _DropDownParams;

  factory DropDownParams.fromJson(Map<String, dynamic> json) =>
      _$DropDownParamsFromJson(json);
}
