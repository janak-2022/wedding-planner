import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'timetable.freezed.dart';
part 'timetable.g.dart';

@freezed
abstract class Timetable with _$Timetable {
  const Timetable._();

  const factory Timetable({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime)
    @Default(TimeOfDay(hour: 0, minute: 0))
    TimeOfDay startTime,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime)
    @Default(TimeOfDay(hour: 0, minute: 0))
    TimeOfDay endTime,
    @Default('') String note,
    @Default('') String cover,
    @Default([]) List<Activity> activity,
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(false) bool deleted,
  }) = _Timetable;

  factory Timetable.fromJson(Map<String, dynamic> json) => _$TimetableFromJson(json);

  List<ActivityParams>? get activities {
    return activity.map((e) => e.toParams()).toList();
  }

  TimetableParams toParams() {
    return TimetableParams(
      id: id,
      name: name,
      date: date,
      startTime: startTime,
      endTime: endTime,
      note: note,
      coverUrl: cover,
      activity: activity.map((e) => e.toParams()).toList(),
    );
  }
}

@freezed
abstract class Activity with _$Activity {
  const Activity._();

  const factory Activity({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime)
    @Default(TimeOfDay(hour: 0, minute: 0))
    TimeOfDay startTime,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime)
    @Default(TimeOfDay(hour: 0, minute: 0))
    TimeOfDay endTime,
    @Default('') String note,
  }) = _Activity;

  factory Activity.fromJson(Map<String, dynamic> json) => _$ActivityFromJson(json);

  ActivityParams toParams() {
    return ActivityParams(
      id: id,
      name: name,
      date: date,
      startTime: startTime,
      endTime: endTime,
      note: note,
    );
  }
}

String? _dateToString(DateTime? value) => value?.toIso8601String();

String _timeToString(TimeOfDay? time) {
  if (time == null) {
    return '00:00';
  }
  return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
}

TimeOfDay _stringToTime(String? timeString) {
  if (timeString == null || timeString.isEmpty) {
    return TimeOfDay(hour: 0, minute: 0);
  }
  try {
    final dt = DateFormat.jm().parse(timeString);
    return TimeOfDay(hour: dt.hour, minute: dt.minute);
  } catch (e) {
    return TimeOfDay(hour: 0, minute: 0);
  }
}
