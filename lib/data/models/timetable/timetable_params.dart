import 'package:freezed_annotation/freezed_annotation.dart';

part 'timetable_params.freezed.dart';
part 'timetable_params.g.dart';

@freezed
abstract class TimetableParams with _$TimetableParams {
  const TimetableParams._();

  const factory TimetableParams({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    @Default('') String name,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @Default('') String startTime,
    @Default('') String endTime,
    @Default('') String note,
    @Default(false) bool cover,
    @JsonKey(includeFromJson: false, includeToJson: false) String? image,
    @Default([]) List<ActivityParams> activity,
  }) = _TimetableParams;

  factory TimetableParams.fromJson(Map<String, dynamic> json) => _$TimetableParamsFromJson(json);
}

@freezed
abstract class ActivityParams with _$ActivityParams {
  const ActivityParams._();

  const factory ActivityParams({
    @Default('') String name,
    @JsonKey(toJson: _dateToString) DateTime? date,
    @Default('') String startTime,
    @Default('') String endTime,
    @Default('') String note,
  }) = _ActivityParams;

  factory ActivityParams.fromJson(Map<String, dynamic> json) => _$ActivityParamsFromJson(json);
}

String? _dateToString(DateTime? value) => value?.toIso8601String();