import 'package:freezed_annotation/freezed_annotation.dart';

part 'feature_params.freezed.dart';
part 'feature_params.g.dart';

@freezed
abstract class FeatureParams with _$FeatureParams {
  const FeatureParams._();

  const factory FeatureParams({
    @Default('') String feature,
    @Default('') String description,
  }) = _FeatureParams;

  factory FeatureParams.fromJson(Map<String, dynamic> json) =>
      _$FeatureParamsFromJson(json);
}
