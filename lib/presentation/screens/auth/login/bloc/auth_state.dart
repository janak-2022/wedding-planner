part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;

  const factory AuthState.loading() = _Loading;

  const factory AuthState.success() = _Success;

  const factory AuthState.failed({InitialData? initial}) = _Failed;
}

extension AuthStateX on AuthState {
  bool get isLoading => this is _Loading;

  bool get isAuthenticated => this is _Success;

  bool get isUnauthenticated => this is _Failed;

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
      AuthState() => initial(),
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
      AuthState() => initial?.call() ?? orElse(),
    };
  }

  bool get isAuthenticating => this is _Loading;
}
