import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_analytics.freezed.dart';
part 'supplier_analytics.g.dart';

@freezed
abstract class SupplierAnalytics with _$SupplierAnalytics {
  const SupplierAnalytics._();

  const factory SupplierAnalytics({
    @Default(0) int totalSupplier,
    @Default(0) int totalActive,
    @Default([]) List<SupplierAnalyticsCount> distinctPayment,
    @Default([]) List<SupplierAnalyticsCount> distinctMenu,
    @Default([]) List<SupplierAnalyticsCount> distinctStatus,
    @Default([]) List<SupplierAnalyticsCount> distinctCategory,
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
    SupplierStatus? status,
  }) = _SupplierAnalyticsCount;

  factory SupplierAnalyticsCount.fromJson(Map<String, dynamic> json) =>
      _$SupplierAnalyticsCountFromJson(json);
}
