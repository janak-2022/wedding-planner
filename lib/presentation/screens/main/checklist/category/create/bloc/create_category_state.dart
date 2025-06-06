part of 'create_category_cubit.dart';

@freezed
class CreateCategoryState with _$CreateCategoryState {
  const factory CreateCategoryState.initial() = _Initial;

  const factory CreateCategoryState.loading() = _Loading;
  const factory CreateCategoryState.success() = _Success;
  const factory CreateCategoryState.failed() = _Failed;
}

extension CreateCategoryStateX on CreateCategoryState {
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
      CreateCategoryState() => initial(),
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
      CreateCategoryState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}
