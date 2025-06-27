import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier.freezed.dart';
part 'supplier.g.dart';

@freezed
abstract class Supplier with _$Supplier {
  const Supplier._();

  const factory Supplier({
    @JsonKey(name: '_id') @Default('') String id,
    @JsonKey(name: 'name') @Default('') String fullName,
    @Default('') String address,
    @Default([]) List<String> attachments,
    Budget? budget,
    Category? category,
    @Default('') String email,
    @Default(false) bool isFavorite,
    @Default('') String notes,
    @Default('') String countryDialCode,
    @Default('') String phone,
    @JsonKey(fromJson: ratingFromJson, toJson: ratingToJson) @Default(Rating.none) Rating rating,
    @Default([]) List<SocialMedia> socialMedia,
    SupplierStatus? status,
    @Default('') String website,
    Wedding? wedding,
    DateTime? createdAt,
    DateTime? updatedAt,
    @Default(0) int amount,
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(false) bool selected,
  }) = _Supplier;

  factory Supplier.fromJson(Map<String, dynamic> json) => _$SupplierFromJson(json);
}

@freezed
abstract class SocialMedia with _$SocialMedia {
  const SocialMedia._();

  const factory SocialMedia({
    @JsonKey(name: '_id', includeToJson: false) @Default('') String id,
    @Default('') String name,
    @Default('') String link,
  }) = _SocialMedia;

  factory SocialMedia.fromJson(Map<String, dynamic> json) => _$SocialMediaFromJson(json);
}
