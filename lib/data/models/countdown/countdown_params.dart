import 'package:freezed_annotation/freezed_annotation.dart';

part 'countdown_params.freezed.dart';
part 'countdown_params.g.dart';

@freezed
abstract class CountdownParams with _$CountdownParams {
  const CountdownParams._();

  const factory CountdownParams({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    @Default('') String title,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @Default('') String layout,
    @Default(false) bool cover,
    String? coverUrl,
    @Default(false) bool dashboard,
    @Default(false) bool widget,
    @Default(false) bool notification,
  }) = _CountdownParams;

  factory CountdownParams.fromJson(Map<String, dynamic> json) =>
      _$CountdownParamsFromJson(json);
}

String? _dateToString(DateTime? value) => value?.toIso8601String();
