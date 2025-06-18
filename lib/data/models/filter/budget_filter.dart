import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget_filter.freezed.dart';

const minBudget = 0;
const maxBudget = 10000;

@freezed
abstract class BudgetFilterData with _$BudgetFilterData {
  const BudgetFilterData._();

  const factory BudgetFilterData({
    DropDown? sortBy,
    BudgetStatus? status,
    DateTime? startDate,
    DateTime? endDate,
    DueStatus? dueDate,
    Category? category,
    @Default(minBudget) int minPrice,
    @Default(maxBudget) int maxPrice,
  }) = _BudgetFilterData;

  bool get filtered {
    return sortBy != null ||
        status != null ||
        startDate != null ||
        endDate != null ||
        dueDate != null ||
        category != null ||
        minPrice > minBudget ||
        maxPrice < maxBudget;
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
}
