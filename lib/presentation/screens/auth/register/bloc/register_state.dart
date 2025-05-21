part of 'register_cubit.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial() = _Initial;

  const factory RegisterState.loading() = _Loading;

  const factory RegisterState.resend() = _Resend;

  const factory RegisterState.success() = _Success;

  const factory RegisterState.failed() = _Failed;
}

extension RegisterStateX on RegisterState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() resend,
    required R Function() success,
    required R Function() failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Resend() => resend(),
      _Success() => success(),
      _Failed() => failed(),
      RegisterState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? resend,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Resend() => resend?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      RegisterState() => initial?.call() ?? orElse(),
    };
  }
}
