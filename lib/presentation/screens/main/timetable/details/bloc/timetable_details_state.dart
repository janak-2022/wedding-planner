part of 'timetable_details_cubit.dart';

@freezed
class TimetableDetailsState with _$TimetableDetailsState {
  const factory TimetableDetailsState.initial() = _Initial;

  const factory TimetableDetailsState.loading() = _Loading;

  const factory TimetableDetailsState.success(Timetable data) = _Success;

  const factory TimetableDetailsState.failed(String message) = _Failed;
}
