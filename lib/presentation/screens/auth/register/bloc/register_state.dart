part of 'register_cubit.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial() = _Initial;

  const factory RegisterState.loading() = _Loading;

  const factory RegisterState.success() = _Success;

  const factory RegisterState.failed({InitialData? initial}) = _Failed;
}

extension RegisterStateX on RegisterState {
  R when<R>({
    required R Function() initial,
    required R Function() authenticating,
    required R Function() authenticated,
    required R Function(InitialData? initial) unauthenticated,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => authenticating(),
      _Success() => authenticated(),
      _Failed(:final initial) => unauthenticated(initial),
      RegisterState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? authenticating,
    R Function()? authenticated,
    R Function(InitialData? initial)? unauthenticated,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => authenticating?.call() ?? orElse(),
      _Success() => authenticated?.call() ?? orElse(),
      _Failed(:final initial) => unauthenticated?.call(initial) ?? orElse(),
      RegisterState() => initial?.call() ?? orElse(),
    };
  }
}
