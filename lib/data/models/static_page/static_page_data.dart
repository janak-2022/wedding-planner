import 'package:freezed_annotation/freezed_annotation.dart';

part 'static_page_data.freezed.dart';
part 'static_page_data.g.dart';

@freezed
abstract class StaticPageData with _$StaticPageData {
  const StaticPageData._();

  const factory StaticPageData({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String description,
    @Default('') String language,
    @Default('') String slug,
    @Default('') String title,
  }) = _StaticPageData;

  factory StaticPageData.fromJson(Map<String, dynamic> json) =>
      _$StaticPageDataFromJson(json);
}
