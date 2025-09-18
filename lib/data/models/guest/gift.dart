import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'gift.freezed.dart';

part 'gift.g.dart';

@freezed
abstract class GiftResponse with _$GiftResponse {
  const GiftResponse._();

  const factory GiftResponse({
    @Default(0) int totalAttending,
    @Default(0) int totalGiftCount,
    @Default(0) int totalGiftValue,
    @Default([]) List<GiftData> gifts,
  }) = _GiftResponse;

  factory GiftResponse.fromJson(Map<String, dynamic> json) =>
      _$GiftResponseFromJson(json);
}

@freezed
abstract class GiftData with _$GiftData {
  const GiftData._();

  const factory GiftData({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String fullName,
    @Default(Gift()) Gift gift,
    @Default(DropDown()) DropDown relationship,
    Status? status,
  }) = _GiftData;

  factory GiftData.fromJson(Map<String, dynamic> json) =>
      _$GiftDataFromJson(json);
}

@freezed
abstract class Gift with _$Gift {
  const Gift._();

  const factory Gift({
    @Default('') String description,
    @JsonKey(fromJson: _fromJson, toJson: _toJson) @Default('') String value,
  }) = _Gift;

  factory Gift.fromJson(Map<String, dynamic> json) => _$GiftFromJson(json);
}

String _fromJson(Object? value) {
  if (value == null) return '';
  return value.toString();
}

Object? _toJson(String value) => int.tryParse(value);
