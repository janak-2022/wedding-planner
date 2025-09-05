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
    @Default('') String groupIcon,
    @Default([]) List<Checklist> checklists,
  }) = _ChecklistGroup;

  factory ChecklistGroup.fromJson(Map<String, dynamic> json) =>
      _$ChecklistGroupFromJson(json);

  bool get selected {
    if (checklists.isEmpty) return false;
    return checklists.every((e) => e.selected);
  }

  ChecklistGroup toggleSelection(bool selected) {
    final items = checklists.map((checklist) {
      return checklist.copyWith(selected: selected);
    }).toList();

    return copyWith(checklists: items);
  }

  List<String> getSelectedIds(){
    return checklists.where((e) => e.selected).map((e) => e.id).toList();
  }

  bool get hasAnyDueDate => checklists.any((e) => e.dueDate != null);
}
