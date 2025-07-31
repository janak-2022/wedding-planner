import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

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

  CountdownParams get params {
    return CountdownParams(
      id: id,
      title: title,
      date: date,
      layout: layout,
      cover: cover.isNotEmpty,
      coverUrl: cover,
      dashboard: dashboard,
      widget: widget,
      notification: notification,
    );
  }
}

String? _dateToString(DateTime? value) => value?.toIso8601String();
