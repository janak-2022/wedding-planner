part of 'search_checklist_cubit.dart';

@freezed
class SearchChecklistState with _$SearchChecklistState {
  const factory SearchChecklistState.initial() = _Initial;

  const factory SearchChecklistState.loading() = _Loading;

  const factory SearchChecklistState.success() = _Success;

  const factory SearchChecklistState.failed() = _Failed;
}

extension SearchChecklistStateX on SearchChecklistState {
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
      SearchChecklistState() => initial(),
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
      SearchChecklistState() => initial?.call() ?? orElse(),
    };
  }
}
