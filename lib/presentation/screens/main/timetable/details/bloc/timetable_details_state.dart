part of 'timetable_details_cubit.dart';

@freezed
class TimetableDetailsState with _$TimetableDetailsState {
  const factory TimetableDetailsState.initial() = _Initial;

  const factory TimetableDetailsState.loading() = _Loading;

  const factory TimetableDetailsState.success(Timetable data) = _Success;

  const factory TimetableDetailsState.failed(String message) = _Failed;
}

extension TimetableDetailsStateX on TimetableDetailsState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(Timetable data) success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Success(:final data) => success(data),
      _Failed(:final message) => failed(message),
      TimetableDetailsState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function(Timetable data)? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success(:final data) => success?.call(data) ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      TimetableDetailsState() => initial?.call() ?? orElse(),
    };
  }
}
