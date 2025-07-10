part of 'create_category_cubit.dart';

@freezed
class CreateCategoryState with _$CreateCategoryState {
  const factory CreateCategoryState.initial() = _Initial;

  const factory CreateCategoryState.loading() = _Loading;
  const factory CreateCategoryState.success() = _Success;
  const factory CreateCategoryState.failed() = _Failed;
}
