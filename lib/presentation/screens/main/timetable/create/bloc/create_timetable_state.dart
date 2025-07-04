part of 'create_timetable_cubit.dart';

@freezed
class CreateTimetableState with _$CreateTimetableState {
  const factory CreateTimetableState.initial() = _Initial;

  const factory CreateTimetableState.loading() = _Loading;

  const factory CreateTimetableState.submit() = _Submit;

  const factory CreateTimetableState.success() = _Success;

  const factory CreateTimetableState.failed(String message) = _Failed;
}

extension CreateTimetableStateX on CreateTimetableState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() submit,
    required R Function() success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Submit() => submit(),
      _Success() => success(),
      _Failed(:final message) => failed(message),
      CreateTimetableState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? submit,
    R Function()? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Submit() => submit?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      CreateTimetableState() => initial?.call() ?? orElse(),
    };
  }
}
