import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_filter.freezed.dart';

@freezed
abstract class GuestFilterData with _$GuestFilterData {
  const GuestFilterData._();

  const factory GuestFilterData({
    DropDown? sortBy,
    Status? status,
    @Default(0) int minAge,
    @Default(100) int maxAge,
    AgeGroup? ageGroup,
    Gender? gender,
    DropDown? table,
    DropDown? menu,
    DropDown? relationship,
    DropDown? accommodation,
    @Default(<DropDown>[]) List<DropDown> tags,
  }) = _GuestFilterData;

  bool get filtered {
    return sortBy != null ||
        status != null ||
        minAge > 0 ||
        maxAge < 100 ||
        ageGroup != null ||
        gender != null ||
        table != null ||
        menu != null ||
        relationship != null ||
        accommodation != null ||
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
