import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_analytics.freezed.dart';

part 'checklist_analytics.g.dart';

@freezed
abstract class ChecklistAnalytics with _$ChecklistAnalytics {
  const ChecklistAnalytics._();

  const factory ChecklistAnalytics({
    @Default(0) int totalAttending,
    @Default(0) int totalInvited,
  }) = _ChecklistAnalytics;

  factory ChecklistAnalytics.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAnalyticsFromJson(json);
}

@freezed
abstract class ChecklistAnalyticsCount with _$ChecklistAnalyticsCount {
  const ChecklistAnalyticsCount._();

  const factory ChecklistAnalyticsCount({
    @Default(0) int count,
    @Default('') String name,
  }) = _ChecklistAnalyticsCount;

  factory ChecklistAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAnalyticsCountFromJson(json);
}
