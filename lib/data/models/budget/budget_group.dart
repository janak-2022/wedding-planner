import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget_group.freezed.dart';

part 'budget_group.g.dart';

@freezed
abstract class BudgetGroup with _$BudgetGroup {
  const BudgetGroup._();

  const factory BudgetGroup({
    @Default(0) int count,
    @Default(0) int paidCount,
    @Default(0) int totalAllocated,
    @Default(0) int totalUtilized,
    @Default(0) int totalPaid,
    @Default(0) int paidAllocated,
    @Default(0) int bookedAllocated,
    @Default(0) int planningAllocated,
    @Default('') String groupName,
    @Default('') String groupIcon,
    @Default([]) List<Budget> budgets,
  }) = _BudgetGroup;

  factory BudgetGroup.fromJson(Map<String, dynamic> json) =>
      _$BudgetGroupFromJson(json);

  int get total => paidAllocated + bookedAllocated + planningAllocated;

  bool get selected {
    if (budgets.isEmpty) return false;
    return budgets.every((e) => e.selected);
  }

  BudgetGroup toggleSelection(bool selected) {
    final items = budgets.map((budget) {
      return budget.copyWith(selected: selected);
    }).toList();

    return copyWith(budgets: items);
  }

  List<String> getSelectedIds() {
    return budgets.where((e) => e.selected).map((e) => e.id).toList();
  }

  List<String> getSelectedPaymentIds() {
    return budgets
        .where((e) => e.selected)
        .map((e) => e.payment?.id ?? '')
        .toList();
  }
}
