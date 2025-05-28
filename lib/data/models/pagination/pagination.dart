import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination.freezed.dart';

part 'pagination.g.dart';

@freezed
abstract class PaginationParams with _$PaginationParams {
  const PaginationParams._();

  const factory PaginationParams({
    @JsonKey(includeToJson: false) @Default(1) int page,
    @JsonKey(includeToJson: false) @Default(10) int pageSize,
    @Default(true) bool pagination,
    @Default('') String search,
    @Default('') String fields,
    @Default(-1) int sort,
    @Default('updatedAt') String sortBy,
  }) = _PaginationParams;

  factory PaginationParams.fromJson(Map<String, Object?> json) =>
      _$PaginationParamsFromJson(json);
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
