import 'package:freezed_annotation/freezed_annotation.dart';

part 'countdown.freezed.dart';
part 'countdown.g.dart';

@freezed
abstract class Countdown with _$Countdown {
  const Countdown._();

  const factory Countdown({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @Default('') String layout,
    @Default('') String cover,
    @Default(false) bool dashboard,
    @Default(false) bool widget,
    @Default(false) bool notification,
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(false) bool deleted,
  }) = _Countdown;

  factory Countdown.fromJson(Map<String, dynamic> json) => _$CountdownFromJson(json);
}

String? _dateToString(DateTime? value) => value?.toIso8601String();
