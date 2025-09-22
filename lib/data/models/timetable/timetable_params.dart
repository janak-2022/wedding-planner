import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'timetable_params.freezed.dart';

part 'timetable_params.g.dart';

@freezed
abstract class TimetableParams with _$TimetableParams {
  const TimetableParams._();

  const factory TimetableParams({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    @Default('') String name,
    @JsonKey(toJson: _dateToString, includeIfNull: false) DateTime? date,
    @JsonKey(
      toJson: _timeToString,
      fromJson: _stringToTime,
      includeIfNull: false,
    )
    TimeOfDay? startTime,
    @JsonKey(
      toJson: _timeToString,
      fromJson: _stringToTime,
      includeIfNull: false,
    )
    TimeOfDay? endTime,
    @JsonKey(includeIfNull: false) String? note,
    @Default(false) bool cover,
    String? coverUrl,
    @Default([]) List<ActivityParams> activity,
  }) = _TimetableParams;

  factory TimetableParams.fromJson(Map<String, dynamic> json) =>
      _$TimetableParamsFromJson(json);
}

@freezed
abstract class ActivityParams with _$ActivityParams {
  const ActivityParams._();

  const factory ActivityParams({
    @JsonKey(includeIfNull: false) String? id,
    @Default('') String name,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime)
    TimeOfDay? startTime,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime) TimeOfDay? endTime,
    @JsonKey(toJson: _emptyToNull) @JsonKey(includeIfNull: false) String? note,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool deleted,
  }) = _ActivityParams;

  factory ActivityParams.fromJson(Map<String, dynamic> json) =>
      _$ActivityParamsFromJson(json);
}

String? _dateToString(DateTime? value) => value?.toIso8601String();

String? _timeToString(TimeOfDay? time) {
  if (time != null) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat.jm().format(dt);
  }
  return null;
}

TimeOfDay _stringToTime(String timeString) {
  final dt = DateFormat.jm().parse(timeString);
  return TimeOfDay(hour: dt.hour, minute: dt.minute);
}

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}
