import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'pagination.freezed.dart';

part 'pagination.g.dart';

@freezed
abstract class PaginationParams with _$PaginationParams {
  const PaginationParams._();

  const factory PaginationParams({
    @Default(false) bool pagination,
    @Default(-1) int sort,
    @JsonKey(includeIfNull: false) String? sortBy,
    @JsonKey(includeIfNull: false) String? groupBy,
    @JsonKey(includeIfNull: false) String? search,
    @JsonKey(includeIfNull: false) String? fields,
    @JsonKey(includeIfNull: false) String? dueDate,
    @JsonKey(includeIfNull: false) String? startDate,
    @JsonKey(includeIfNull: false) String? endDate,
    @JsonKey(includeIfNull: false) String? payments,
    @JsonKey(includeIfNull: false) String? assign,
    @JsonKey(includeIfNull: false, toJson: _ageToJson) Range? age,
    @JsonKey(includeIfNull: false) String? status,
    @JsonKey(includeIfNull: false) String? priority,
    @JsonKey(includeIfNull: false) String? category,
    @JsonKey(includeIfNull: false) String? ageGroup,
    @JsonKey(includeIfNull: false) String? table,
    @JsonKey(includeIfNull: false) String? menu,
    @JsonKey(includeIfNull: false) String? gender,
    @JsonKey(includeIfNull: false) String? relationship,
    @JsonKey(includeIfNull: false) String? accommodation,
    @JsonKey(includeIfNull: false) List<String>? tag,
    @JsonKey(includeToJson: false) @Default(0) int page,
    @JsonKey(includeToJson: false) @Default(20) int limit,
    @JsonKey(includeIfNull: false, toJson: _priceToJson) Range? priceRange,
    @JsonKey(includeIfNull: false, toJson: _ratingToJson) Range? rating,
  }) = _PaginationParams;

  factory PaginationParams.fromJson(Map<String, Object?> json) =>
      _$PaginationParamsFromJson(json);
}

Map<String, dynamic>? _ageToJson(Range? value) {
  if (value == Constants.age) return null;
  return value?.toJson();
}

Map<String, dynamic>? _priceToJson(Range? value) {
  if (value == Constants.budget) return null;
  return value?.toJson();
}

Map<String, dynamic>? _ratingToJson(Range? value) {
  if (value == Constants.rating) return null;
  return value?.toJson();
}

@freezed
abstract class Range with _$Range {
  const Range._();

  const factory Range({required int min, required int max}) = _Range;

  factory Range.fromJson(Map<String, dynamic> json) => _$RangeFromJson(json);
}

@Freezed(genericArgumentFactories: true)
abstract class PaginationData<T> with _$PaginationData<T> {
  const PaginationData._();

  const factory PaginationData({
    @Default(0) int page,
    @Default(0) int limit,
    @Default(0) int totalDocs,
    @Default(0) int totalPages,
    @Default([]) List<T> docs,
  }) = _PaginationData;

  factory PaginationData.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$PaginationDataFromJson(json, fromJsonT);

  bool isLastPage() {
    return page >= totalPages;
  }
}
