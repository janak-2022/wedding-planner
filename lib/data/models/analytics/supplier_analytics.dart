import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_analytics.freezed.dart';

part 'supplier_analytics.g.dart';

@freezed
abstract class SupplierAnalytics with _$SupplierAnalytics {
  const SupplierAnalytics._();

  const factory SupplierAnalytics({
    @Default(0) int totalSuppliers,
    @Default(0) int totalActiveSuppliers,
    @Default([]) List<SupplierAnalyticsCount> distinctRating,
    @Default([]) List<SupplierAnalyticsCount> distinctStatus,
    @Default([]) List<SupplierAnalyticsCount> distinctCategory,
    @Default([]) List<SupplierAnalyticsCount> distinctPayment,
  }) = _SupplierAnalytics;

  factory SupplierAnalytics.fromJson(Map<String, dynamic> json) =>
      _$SupplierAnalyticsFromJson(json);
}

@freezed
abstract class SupplierAnalyticsCount with _$SupplierAnalyticsCount {
  const SupplierAnalyticsCount._();

  const factory SupplierAnalyticsCount({
    @Default('') String name,
    @Default('') String icon,
    @Default(0) int count,
    @Default(0) int identifiedCount,
    @Default(0) int requestedCount,
    @Default(0) int rejectedCount,
    @Default(0) int bookedCount,
    SupplierStatus? status,
    @JsonKey(fromJson: ratingFromJson, toJson: ratingToJson)
    @Default(Rating.none)
    Rating rating,
  }) = _SupplierAnalyticsCount;

  factory SupplierAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$SupplierAnalyticsCountFromJson(json);

  int get total =>
      identifiedCount + requestedCount + rejectedCount + bookedCount;
}
