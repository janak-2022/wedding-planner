part of 'event_details_cubit.dart';

@freezed
class EventDetailsState with _$EventDetailsState {
  const factory EventDetailsState.initial() = _Initial;

  const factory EventDetailsState.loading() = _Loading;

  const factory EventDetailsState.success(Timetable data) = _Success;

  const factory EventDetailsState.failed(String message) = _Failed;
}

extension EventDetailsStateX on EventDetailsState {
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
      EventDetailsState() => initial(),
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
      EventDetailsState() => initial?.call() ?? orElse(),
    };
  }
}
