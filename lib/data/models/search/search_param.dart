import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_param.freezed.dart';

part 'search_param.g.dart';

@freezed
abstract class SearchParam with _$SearchParam{
  const SearchParam._();

  const factory SearchParam({
    @Default('') String search,

  }) = _SearchParam;

  factory SearchParam.fromJson(Map<String, dynamic> json) =>
      _$SearchParamFromJson(json);
}
