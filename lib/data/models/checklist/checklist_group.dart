import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_group.freezed.dart';

part 'checklist_group.g.dart';

@freezed
abstract class ChecklistGroup with _$ChecklistGroup {
  const ChecklistGroup._();

  const factory ChecklistGroup({
    @Default(0) int count,
    @Default('') String groupName,
    @Default('') String groupValue,
    @Default([]) List<Checklist> checklists,
  }) = _ChecklistGroup;

  factory ChecklistGroup.fromJson(Map<String, dynamic> json) =>
      _$ChecklistGroupFromJson(json);
}
