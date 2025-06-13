import 'package:freezed_annotation/freezed_annotation.dart';

part 'wedding_data.freezed.dart';
part 'wedding_data.g.dart';

@freezed
abstract class WeddingData with _$WeddingData {
  const WeddingData._();

  const factory WeddingData({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String partner1Name,
    @Default('') String partner2Name,
  }) = _WeddingData;

  factory WeddingData.fromJson(Map<String, dynamic> json) =>
      _$WeddingDataFromJson(json);
}
