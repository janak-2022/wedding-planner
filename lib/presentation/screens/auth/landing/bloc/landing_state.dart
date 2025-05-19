part of 'landing_cubit.dart';

@freezed
class LandingState with _$LandingState {
  const factory LandingState.initial() = _Initial;

  const factory LandingState.loading() = _Loading;

  const factory LandingState.success() = _Success;

  const factory LandingState.failed() = _Failed;
}

extension LandingStateX on LandingState {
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
      LandingState() => initial?.call() ?? orElse(),
    };
  }
}
