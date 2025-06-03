part of 'guests_cubit.dart';

@freezed
class GuestsState with _$GuestsState {
  const factory GuestsState.initial() = _Initial;

  const factory GuestsState.loading() = _Loading;

  const factory GuestsState.success() = _Success;

  const factory GuestsState.failed() = _Failed;
}

extension GuestsStateX on GuestsState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() success,
    required R Function() failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Success() => success(),
      _Failed() => failed(),
      GuestsState() => initial(),
    };
  }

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
      GuestsState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}
