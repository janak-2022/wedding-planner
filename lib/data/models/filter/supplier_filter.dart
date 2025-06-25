import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_filter.freezed.dart';

const minSupplierRating = 0;
const maxSupplierRating = 5;

@freezed
abstract class SupplierFilterData with _$SupplierFilterData {
  const SupplierFilterData._();

  const factory SupplierFilterData({
    DropDown? sortBy,
    SupplierStatus? status,
    String? payment,
    Category? category,
    @Default(minBudgetPrice) int minPrice,
    @Default(maxBudgetPrice) int maxPrice,
    @Default(minSupplierRating) int minRating,
    @Default(maxSupplierRating) int maxRating,
  }) = _SupplierFilterData;

  bool get filtered {
    return sortBy != null ||
        status != null ||
        payment != null ||
        category != null ||
        minPrice > minBudgetPrice ||
        maxPrice < maxBudgetPrice ||
        minRating > minSupplierRating ||
        maxRating < maxSupplierRating;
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
