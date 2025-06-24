import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_filter.freezed.dart';

@freezed
abstract class SupplierFilterData with _$SupplierFilterData {
  const SupplierFilterData._();

  const factory SupplierFilterData({
    DropDown? sortBy,
  }) = _SupplierFilterData;

  bool get filtered {
    return sortBy != null;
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
      return 'date';
    }
    return 'groupName';
  }
}
