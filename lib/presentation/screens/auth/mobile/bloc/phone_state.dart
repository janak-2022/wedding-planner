part of 'phone_cubit.dart';

@freezed
class PhoneState with _$PhoneState {
  const factory PhoneState.initial() = _Initial;

  const factory PhoneState.loading() = _Loading;

  const factory PhoneState.resend() = _Resend;

  const factory PhoneState.success() = _Success;

  const factory PhoneState.failed() = _Failed;
}

extension PhoneStateX on PhoneState {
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
      PhoneState() => initial(),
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
      PhoneState() => initial?.call() ?? orElse(),
    };
  }
}
