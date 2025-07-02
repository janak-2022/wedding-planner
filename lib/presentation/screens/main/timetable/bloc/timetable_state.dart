part of 'timetable_cubit.dart';

@freezed
class TimetableState with _$TimetableState {
  const factory TimetableState.initial() = _Initial;

  const factory TimetableState.refresh() = _Refreshing;

  const factory TimetableState.loading() = _Loading;

  const factory TimetableState.success() = _Success;

  const factory TimetableState.failed(String message) = _Failed;
}

extension TimetableStateX on TimetableState {
  R when<R>({
    required R Function() initial,
    required R Function() refresh,
    required R Function() loading,
    required R Function() success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Refreshing() => refresh(),
      _Loading() => loading(),
      _Success() => success(),
      _Failed(:final message) => failed(message),
      TimetableState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? refresh,
    R Function()? loading,
    R Function()? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Refreshing() => refresh?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      TimetableState() => initial?.call() ?? orElse(),
    };
  }
}
