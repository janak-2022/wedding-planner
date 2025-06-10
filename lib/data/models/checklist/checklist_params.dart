import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist_params.freezed.dart';
part 'checklist_params.g.dart';

@freezed
abstract class ChecklistParams with _$ChecklistParams {
  const ChecklistParams._();

  const factory ChecklistParams({
    @Default('') String title,
    @Default('') String status,
    @JsonKey(includeIfNull: false) String? category,
    @JsonKey(includeIfNull: false) String? priority,
    @JsonKey(includeIfNull: false) String? assign,
    @JsonKey(includeIfNull: false) DateTime? dueDate,
    @JsonKey(includeIfNull: false) String? note,
    @JsonKey(includeIfNull: false) int? attachments,
    @JsonKey(includeIfNull: false) List<String>? tags,
  }) = _ChecklistParams;

  factory ChecklistParams.fromJson(Map<String, dynamic> json) =>
      _$ChecklistParamsFromJson(json);
}
