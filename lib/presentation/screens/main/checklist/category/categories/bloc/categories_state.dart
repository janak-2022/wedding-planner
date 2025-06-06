part of 'categories_cubit.dart';

@freezed
class CategoriesState with _$CategoriesState {
  const factory CategoriesState.initial() = _Initial;

  const factory CategoriesState.loading() = _Loading;

  const factory CategoriesState.success(List<Category> items) = _Success;

  const factory CategoriesState.failed() = _Failed;
}

extension CategoriesStateX on CategoriesState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(List<Category> items) success,
    required R Function() failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Success(:final items) => success(items),
      _Failed() => failed(),
      CategoriesState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function(List<Category> items)? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success(:final items) => success?.call(items) ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      CategoriesState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}