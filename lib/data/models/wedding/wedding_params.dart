import 'package:freezed_annotation/freezed_annotation.dart';

part 'wedding_params.freezed.dart';

part 'wedding_params.g.dart';

@freezed
abstract class WeddingParams with _$WeddingParams {
  const WeddingParams._();

  const factory WeddingParams({
    @JsonKey(includeIfNull: false) String? weddingId,
    @JsonKey(includeIfNull: false) DateTime? weddingDate,
    @JsonKey(includeIfNull: false) int? marriageYear,
    @JsonKey(includeIfNull: false) String? partner1,
    @JsonKey(includeIfNull: false) String? partner2,
    @JsonKey(includeIfNull: false) String? partner1Name,
    @JsonKey(includeIfNull: false) String? partner2Name,
    @JsonKey(includeIfNull: false) String? days,
    @JsonKey(includeIfNull: false) String? season,
    @JsonKey(includeIfNull: false) int? budget,
  }) = _WeddingParams;

  factory WeddingParams.fromJson(Map<String, dynamic> json) =>
      _$WeddingParamsFromJson(json);
}
