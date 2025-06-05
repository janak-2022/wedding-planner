import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_analytics.freezed.dart';

part 'guest_analytics.g.dart';

@freezed
abstract class GuestAnalytics with _$GuestAnalytics {
  const GuestAnalytics._();

  const factory GuestAnalytics({
    @Default([]) List<GuestAnalyticsCount> distinctAgeGroup,
    @Default([]) List<GuestAnalyticsCount> distinctGender,
    @Default([]) List<GuestAnalyticsCount> distinctMenu,
    @Default([]) List<GuestAnalyticsCount> distinctRelationship,
    @Default([]) List<GuestAnalyticsCount> distinctStatus,
    @Default(0) int totalAttending,
    @Default(5) int totalInvited,
  }) = _GuestAnalytics;

  factory GuestAnalytics.fromJson(Map<String, dynamic> json) =>
      _$GuestAnalyticsFromJson(json);
}

@freezed
abstract class GuestAnalyticsCount with _$GuestAnalyticsCount {
  const GuestAnalyticsCount._();

  const factory GuestAnalyticsCount({
    @Default(0) int count,
    @Default('') String name,
    @Default('') String menu,
    @Default('') String relationship,
    AgeGroup? ageGroup,
    Gender? gender,
    Status? status,
  }) = _GuestAnalyticsCount;

  factory GuestAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$GuestAnalyticsCountFromJson(json);
}
