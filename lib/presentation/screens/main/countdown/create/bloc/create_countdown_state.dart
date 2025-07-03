part of 'create_countdown_cubit.dart';

@freezed
class CreateCountdownState with _$CreateCountdownState {
  const factory CreateCountdownState.initial() = _Initial;

  const factory CreateCountdownState.loading() = _Loading;

  const factory CreateCountdownState.success() = _Success;

  const factory CreateCountdownState.failed(String message) = _Failed;
}

extension CreateCountdownStateX on CreateCountdownState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Success() => success(),
      _Failed(:final message) => failed(message),
      CreateCountdownState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      CreateCountdownState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}
