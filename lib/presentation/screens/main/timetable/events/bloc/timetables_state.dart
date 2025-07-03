part of 'timetables_cubit.dart';

@freezed
class TimetablesState with _$TimetablesState {
  const factory TimetablesState.initial() = _Initial;

  const factory TimetablesState.refresh() = _Refreshing;

  const factory TimetablesState.loading() = _Loading;

  const factory TimetablesState.success() = _Success;

  const factory TimetablesState.failed(String message) = _Failed;
}

extension TimetablesStateX on TimetablesState {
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
      TimetablesState() => initial(),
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
      TimetablesState() => initial?.call() ?? orElse(),
    };
  }
}
