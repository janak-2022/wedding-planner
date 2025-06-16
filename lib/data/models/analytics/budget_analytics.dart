import 'package:freezed_annotation/freezed_annotation.dart';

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
  }) = _BudgetAnalytics;

  factory BudgetAnalytics.fromJson(Map<String, dynamic> json) =>
      _$BudgetAnalyticsFromJson(json);
}

@freezed
abstract class BudgetAnalyticsCount with _$BudgetAnalyticsCount {
  const BudgetAnalyticsCount._();

  const factory BudgetAnalyticsCount({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
  }) = _BudgetAnalyticsCount;

  factory BudgetAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$BudgetAnalyticsCountFromJson(json);
}
