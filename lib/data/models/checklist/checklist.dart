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
    @JsonKey(unknownEnumValue: TaskPriority.low)
    @Default(TaskPriority.low)
    TaskPriority priority,
    Category? category,
    WeddingData? wedding,
    WeddingUsers? assign,
    DateTime? dueDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    @Default('') String note,
    @Default([]) List<String> attachments,
    @Default([]) List<DropDown> tag,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _Checklist;

  factory Checklist.fromJson(Map<String, dynamic> json) =>
      _$ChecklistFromJson(json);
}
