part of 'search_budget_cubit.dart';

@freezed
class SearchBudgetState with _$SearchBudgetState {
  const factory SearchBudgetState.initial() = _Initial;

  const factory SearchBudgetState.loading() = _Loading;

  const factory SearchBudgetState.success() = _Success;

  const factory SearchBudgetState.failed() = _Failed;
}

extension SearchBudgetStateX on SearchBudgetState {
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
      SearchBudgetState() => initial(),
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
      SearchBudgetState() => initial?.call() ?? orElse(),
    };
  }
}
