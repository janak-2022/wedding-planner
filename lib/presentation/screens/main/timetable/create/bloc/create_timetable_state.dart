part of 'create_timetable_cubit.dart';

@freezed
class CreateTimetableState with _$CreateTimetableState {
  const factory CreateTimetableState.initial() = _Initial;

  const factory CreateTimetableState.loading() = _Loading;

  const factory CreateTimetableState.submit() = _Submit;

  const factory CreateTimetableState.success() = _Success;

  const factory CreateTimetableState.failed(String message) = _Failed;
}
