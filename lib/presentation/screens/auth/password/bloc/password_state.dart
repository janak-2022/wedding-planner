part of 'password_cubit.dart';

@freezed
class PasswordState with _$PasswordState {
  const factory PasswordState.initial() = _Initial;

  const factory PasswordState.loading() = _Loading;

  const factory PasswordState.success() = _Success;

  const factory PasswordState.failed() = _Failed;
}

extension PasswordStateX on PasswordState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      PasswordState() => initial?.call() ?? orElse(),
    };
  }
}
