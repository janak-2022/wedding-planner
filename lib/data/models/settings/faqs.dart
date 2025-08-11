import 'package:freezed_annotation/freezed_annotation.dart';

part 'faqs.freezed.dart';
part 'faqs.g.dart';

@freezed
abstract class FaqsCategory with _$FaqsCategory {
  const FaqsCategory._();

  const factory FaqsCategory({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
    @Default('') String icon,
    @Default([]) List<Faqs> faqs,
    @JsonKey(includeFromJson: false) @Default(false) bool selected,
  }) = _FaqsCategory;

  factory FaqsCategory.fromJson(Map<String, dynamic> json) =>
      _$FaqsCategoryFromJson(json);
}

@freezed
abstract class Faqs with _$Faqs {
  const Faqs._();

  const factory Faqs({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String question,
    @Default('') String answer,
  }) = _Faqs;

  factory Faqs.fromJson(Map<String, dynamic> json) => _$FaqsFromJson(json);
}
