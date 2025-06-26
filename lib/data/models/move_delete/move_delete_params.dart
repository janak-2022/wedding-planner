import 'package:freezed_annotation/freezed_annotation.dart';

part 'move_delete_params.freezed.dart';
part 'move_delete_params.g.dart';

@freezed
abstract class MoveDeleteParams with _$MoveDeleteParams {
  const MoveDeleteParams._();

  const factory MoveDeleteParams({
    @JsonKey(includeIfNull: false) List<String>? guests,
    @JsonKey(includeIfNull: false) List<String>? checklist,
    @JsonKey(includeIfNull: false) List<String>? budgets,
    @JsonKey(includeIfNull: false) List<String>? suppliers,
    @JsonKey(includeIfNull: false) String? field,
    @JsonKey(includeIfNull: false) String? value,
  }) = _MoveDeleteParams;

  factory MoveDeleteParams.fromJson(Map<String, dynamic> json) =>
      _$MoveDeleteParamsFromJson(json);
}
