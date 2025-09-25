import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget_analytics.freezed.dart';
part 'budget_analytics.g.dart';

@freezed
abstract class BudgetAnalytics with _$BudgetAnalytics {
  const BudgetAnalytics._();

  const factory BudgetAnalytics({
    @Default(0) int totalBudget,
    @Default(0) int totalCount,
    @Default(0) int totalPaid,
    @Default(0) int totalPending,
    @Default([]) List<BudgetAnalyticsCount> distinctWeek,
    @Default([]) List<BudgetAnalyticsCount> distinctStatus,
    @Default([]) List<BudgetAnalyticsCount> distinctCategory,
  }) = _BudgetAnalytics;

  factory BudgetAnalytics.fromJson(Map<String, dynamic> json) =>
      _$BudgetAnalyticsFromJson(json);
}

@freezed
abstract class BudgetAnalyticsCount with _$BudgetAnalyticsCount {
  const BudgetAnalyticsCount._();

  const factory BudgetAnalyticsCount({
    @Default('') String name,
    @Default('') String icon,
    @Default(0) int count,
    @Default(0) int weekNumber,
    @Default(0) int totalPaid,
    @Default(0) int totalPending,
    @Default(0) int totalAllocated,
    @Default(0) int totalUtilized,
    @Default(0) int paidAllocated,
    @Default(0) int bookedAllocated,
    @Default(0) int planningAllocated,
    BudgetStatus? status,
  }) = _BudgetAnalyticsCount;

  factory BudgetAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$BudgetAnalyticsCountFromJson(json);

  int get total => paidAllocated + bookedAllocated + planningAllocated;
}
