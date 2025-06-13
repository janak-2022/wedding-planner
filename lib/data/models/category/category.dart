import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';

part 'category.g.dart';

@freezed
abstract class Category with _$Category {
  Category._();

  factory Category({
    @JsonKey(name: '_id', includeToJson: false) String? id,
    @Default('') String icon,
    @Default('') String name,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isDeleted,
  }) = _Category;

  factory Category.fromJson(Map<String, Object?> json) =>
      _$CategoryFromJson(json);
}
