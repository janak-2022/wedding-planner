part of 'search_guest_cubit.dart';

@freezed
class SearchGuestState with _$SearchGuestState {
  const factory SearchGuestState.initial() = _Initial;
  const factory SearchGuestState.loading() = _Loading;
  const factory SearchGuestState.success() = _Success;
  const factory SearchGuestState.failed() = _Failed;
}

extension SearchGuestStateX on SearchGuestState {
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
      SearchGuestState() => initial(),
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
      SearchGuestState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}
