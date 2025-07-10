part of 'categories_cubit.dart';

@freezed
class CategoriesState with _$CategoriesState {
  const factory CategoriesState.initial() = _Initial;

  const factory CategoriesState.loading() = _Loading;

  const factory CategoriesState.success() = _Success;

  const factory CategoriesState.failed() = _Failed;
}

extension CategoriesStateX on CategoriesState {
  bool get isLoading => this is _Loading;
}
