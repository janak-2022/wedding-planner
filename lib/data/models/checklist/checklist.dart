import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist.freezed.dart';
part 'checklist.g.dart';

@freezed
abstract class Checklist with _$Checklist {
  const Checklist._();

  const factory Checklist({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @JsonKey(unknownEnumValue: TaskStatus.toDo)
    @Default(TaskStatus.toDo)
    TaskStatus status,
    TaskPriority? priority,
    Category? category,
    WeddingData? wedding,
    WeddingUsers? assign,
    DateTime? dueDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    @Default('') String note,
    @Default([]) List<String> attachments,
    @Default([]) List<DropDown> tag,
    @Default([]) List<Subtask> subtask,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _Checklist;

  factory Checklist.fromJson(Map<String, dynamic> json) =>
      _$ChecklistFromJson(json);
}

@freezed
abstract class Subtask with _$Subtask {
  const Subtask._();

  const factory Subtask({
    @Default('') String title,
    @Default(false) bool isCompleted,
  }) = _Subtask;

  factory Subtask.fromJson(Map<String, dynamic> json) =>
      _$SubtaskFromJson(json);
}
