import 'package:freezed_annotation/freezed_annotation.dart';

part 'bloc.freezed.dart';

part 'bloc.g.dart';

@freezed
abstract class Blog with _$Blog {
  Blog._();

  factory Blog({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String cover,
    @Default('') String title,
    @Default('') String author,
    @Default('') String description,
    DateTime? createdAt,
    @Default(false) bool favourite,
  }) = _Blog;

  factory Blog.fromJson(Map<String, Object?> json) => _$BlogFromJson(json);
}
