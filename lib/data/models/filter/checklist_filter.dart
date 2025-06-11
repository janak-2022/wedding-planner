import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_filter.freezed.dart';

@freezed
abstract class ChecklistFilterData with _$ChecklistFilterData {
  const ChecklistFilterData._();

  const factory ChecklistFilterData({
    DropDown? sortBy,
    TaskStatus? status,
    TaskPriority? priority,
    DateTime? startDate,
    DateTime? endDate,
    DueStatus? dueDate,
    Category? category,
    DropDown? owner,
    @Default(<DropDown>[]) List<DropDown> tags,
  }) = _ChecklistFilterData;

  bool get filtered {
    return sortBy != null ||
        status != null ||
        priority != null ||
        startDate != null ||
        endDate != null ||
        dueDate != null ||
        category != null ||
        owner != null ||
        tags.isNotEmpty;
  }

  int getSort() {
    if (sortBy?.id == '2' || sortBy?.id == '3') {
      return 1;
    }
    return -1;
  }

  String getSortBy() {
    if (sortBy?.id == '3' || sortBy?.id == '4') {
      return 'name';
    }
    if (sortBy?.id == '1' || sortBy?.id == '2') {
      return 'createdAt';
    }
    return 'groupName';
  }

  List<String>? getTags() {
    return tags.isNotEmpty ? tags.map((e) => e.id).toList() : null;
  }
}
