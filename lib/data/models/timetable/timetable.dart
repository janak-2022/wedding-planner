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
    TimeOfDay? startTime,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime) TimeOfDay? endTime,
    @Default('') String note,
    @JsonKey(fromJson: _stringToBool) @Default(false) bool? cover,
    @Default('') String image,
    @Default([]) List<Activity> activities,
    //Wedding? wedding,
    DateTime? createdAt,
    DateTime? updatedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _Timetable;

  factory Timetable.fromJson(Map<String, dynamic> json) =>
      _$TimetableFromJson(json);

  TimetableParams toParams() {
    return TimetableParams(
      id: id,
      name: name,
      date: date,
      startTime: startTime,
      endTime: endTime,
      note: note,
      cover: cover ?? false,
      image: image,
      activity: activities.map((e) => e.toParams()).toList(),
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
    TimeOfDay? startTime,
    @JsonKey(toJson: _timeToString, fromJson: _stringToTime) TimeOfDay? endTime,
    @Default('') String note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Activity;

  factory Activity.fromJson(Map<String, dynamic> json) =>
      _$ActivityFromJson(json);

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
  final now = DateTime.now();
  final dt = DateTime(
    now.year,
    now.month,
    now.day,
    time?.hour ?? 0,
    time?.minute ?? 0,
  );
  return DateFormat.jm().format(dt);
}

TimeOfDay? _stringToTime(String? timeString) {
  if (timeString == null || timeString.isEmpty) {
    return null;
  }
  try {
    final dt = DateFormat.jm().parse(timeString);
    return TimeOfDay(hour: dt.hour, minute: dt.minute);
  } catch (e) {
    return null;
  }
}

bool? _stringToBool(dynamic value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is String) {
    return value.toLowerCase() == 'true' || value == '1';
  }
  if (value is int) {
    return value == 1;
  }
  return false;
}
