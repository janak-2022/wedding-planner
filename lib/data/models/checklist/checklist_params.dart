import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/data/models/enum/task_priority.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_params.freezed.dart';
part 'checklist_params.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

int? _toLength(List<String>? values) => values?.length;

@freezed
abstract class ChecklistParams with _$ChecklistParams {
  const ChecklistParams._();

  const factory ChecklistParams({
    @Default('') String title,
    TaskStatus? status,
    TaskPriority? priority,
    @JsonKey(toJson: _emptyToNull) String? category,
    @JsonKey(toJson: _emptyToNull) String? assign,
    DateTime? dueDate,
    @JsonKey(toJson: _emptyToNull) String? note,
    @JsonKey(toJson: _toLength) List<String>? attachments,
    List<String>? tag,
  }) = _ChecklistParams;

  factory ChecklistParams.fromJson(Map<String, dynamic> json) =>
      _$ChecklistParamsFromJson(json);
}
