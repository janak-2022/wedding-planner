import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_params.freezed.dart';

part 'analytics_params.g.dart';

@freezed
abstract class AnalyticsParams with _$AnalyticsParams {
  const AnalyticsParams._();

  const factory AnalyticsParams({
    @JsonKey(includeIfNull: false) String? month,
    @JsonKey(includeIfNull: false) String? year,
  }) = _AnalyticsParams;

  factory AnalyticsParams.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsParamsFromJson(json);
}
