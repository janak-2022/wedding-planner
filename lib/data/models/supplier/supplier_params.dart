import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/data/index.dart';

part 'supplier_params.freezed.dart';
part 'supplier_params.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

int? _toLength(List<String>? values) => values?.length;

@freezed
abstract class SupplierParams with _$SupplierParams {
  const SupplierParams._();

  const factory SupplierParams({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    @Default('') String name,
    @JsonKey(toJson: _emptyToNull) String? category,
    @JsonKey(toJson: _emptyToNull) String? notes,
    @JsonKey(toJson: _emptyToNull) String? phone,
    @JsonKey(toJson: _emptyToNull) String? email,
    @JsonKey(toJson: _emptyToNull) String? address,
    List<SocialMedia>? socialMedia,
    @JsonKey(toJson: _emptyToNull) String? website,
    @Default(false) bool isFavorite,
    @Default('') String status,
    @Default(0) int rating,
    @JsonKey(toJson: _toLength) List<String>? attachments,
    @JsonKey(toJson: _emptyToNull) String? budget,
  }) = _SupplierParams;

  factory SupplierParams.fromJson(Map<String, dynamic> json) =>
      _$SupplierParamsFromJson(json);
}

@freezed
abstract class SocialMedia with _$SocialMedia {
  const SocialMedia._();

  const factory SocialMedia({
    @Default('') String name,
    @Default('') String link,
  }) = _SocialMedia;

  factory SocialMedia.fromJson(Map<String, dynamic> json) =>
      _$SocialMediaFromJson(json);
}
