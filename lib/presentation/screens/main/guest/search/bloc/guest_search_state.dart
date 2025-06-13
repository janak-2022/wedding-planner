part of 'guest_search_cubit.dart';

@freezed
class GuestSearchState with _$GuestSearchState {
  const factory GuestSearchState.initial() = _Initial;
  const factory GuestSearchState.loading() = _Loading;
  const factory GuestSearchState.success() = _Success;
  const factory GuestSearchState.failed() = _Failed;
}

extension GuestSearchStateX on GuestSearchState {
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
      GuestSearchState() => initial(),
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
      GuestSearchState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}
