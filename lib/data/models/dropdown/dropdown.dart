

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dropdown.freezed.dart';

part 'dropdown.g.dart';

@freezed
abstract class Dropdown with _$Dropdown {
  const Dropdown._();

  const factory Dropdown({
    @JsonKey(name: '_id') @Default('') String id,
    @Default(0) int capacity,
    @Default('') String name,

  }) = _Dropdown;

  factory Dropdown.fromJson(Map<String, dynamic> json) =>
      _$DropdownFromJson(json);
}
