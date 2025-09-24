import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_analytics.freezed.dart';

part 'checklist_analytics.g.dart';

@freezed
abstract class ChecklistAnalytics with _$ChecklistAnalytics {
  const ChecklistAnalytics._();

  const factory ChecklistAnalytics({
    @Default(0) int totalDoneChecklist,
    @Default(0) int totalChecklist,
    @Default(0) int totalRemaining,
    @Default([]) List<ChecklistAnalyticsCount> distinctAssign,
    @Default([]) List<ChecklistAnalyticsCount> distinctCategory,
    @Default([]) List<ChecklistAnalyticsCount> distinctPriority,
    @Default([]) List<ChecklistAnalyticsCount> distinctStatus,
    @Default([]) List<ChecklistAnalyticsCount> distinctWeek,
    @Default([]) List<ChecklistAnalyticsCount> overdueChecklist,
  }) = _ChecklistAnalytics;

  factory ChecklistAnalytics.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAnalyticsFromJson(json);
}

@freezed
abstract class ChecklistAnalyticsCount with _$ChecklistAnalyticsCount {
  const ChecklistAnalyticsCount._();

  const factory ChecklistAnalyticsCount({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @Default('') String name,
    @Default('') String icon,
    @Default(0) int count,
    @Default(0) int doneCount,
    @Default(0) int todoCount,
    @Default(0) int inProgressCount,
    @Default(0) int weekNumber,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? dueDate,
    @Default('') String assignName,
    @Default('') String categoryName,
    @Default('') String categoryIcon,
  }) = _ChecklistAnalyticsCount;

  factory ChecklistAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAnalyticsCountFromJson(json);

  int get totalCount => doneCount + todoCount + inProgressCount;
}
