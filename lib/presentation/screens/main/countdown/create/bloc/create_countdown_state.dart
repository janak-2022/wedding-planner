part of 'create_countdown_cubit.dart';

@freezed
class CreateCountdownState with _$CreateCountdownState {
  const factory CreateCountdownState.initial() = _Initial;

  const factory CreateCountdownState.loading() = _Loading;

  const factory CreateCountdownState.submit() = _Submit;

  const factory CreateCountdownState.success() = _Success;

  const factory CreateCountdownState.failed() = _Failed;
}

extension CreateCountdownStateX on CreateCountdownState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? submit,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Submit() => submit?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      CreateCountdownState() => initial?.call() ?? orElse(),
    };
  }
}
