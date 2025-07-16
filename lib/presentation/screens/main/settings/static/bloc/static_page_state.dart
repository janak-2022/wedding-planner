part of 'static_page_cubit.dart';

@freezed
class StaticPageState with _$StaticPageState {
  const factory StaticPageState.initial() = _Initial;

  const factory StaticPageState.loading() = _Loading;

  const factory StaticPageState.success(StaticPageData data) = _Success;

  const factory StaticPageState.failed() = _Failed;
}
