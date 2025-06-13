import 'package:freezed_annotation/freezed_annotation.dart';

part 'search.freezed.dart';

part 'search.g.dart';

@freezed
abstract class Search with _$Search{
  const Search._();

  const factory Search({

    @Default([]) List<SearchData> result,

  }) = _Search;

  factory Search.fromJson(Map<String, dynamic> json) =>
      _$SearchFromJson(json);
}

@freezed
abstract class SearchData with _$SearchData{
  const SearchData._();

  const factory SearchData({

    @Default('') String id,
    @Default('') String status,
    @Default('') String fullName,


  }) = _SearchData;

  factory SearchData.fromJson(Map<String, dynamic> json) =>
      _$SearchDataFromJson(json);
}
